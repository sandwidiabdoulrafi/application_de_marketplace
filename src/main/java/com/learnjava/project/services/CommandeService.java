package com.learnjava.project.services;

import java.util.Date;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.learnjava.project.models.Commande;
import com.learnjava.project.models.CommandeItem;
import com.learnjava.project.models.Panier;
import com.learnjava.project.models.PanierItem;
import com.learnjava.project.models.Produit;
import com.learnjava.project.models.StatutCommande;
import com.learnjava.project.models.Utilisateur;
import com.learnjava.project.repository.CommandeRepository;

@Service
@Transactional
public class CommandeService {
    
    @Autowired
    private CommandeRepository commandeRepository;
    
    @Autowired
    private ProduitService produitService;
    
    /**
     * Créer une commande à partir du panier
     */
    @Transactional
    public Commande creerCommande(Utilisateur user, Panier panier, String adresseLivraison, String notes) {
        if (panier == null || panier.getItems().isEmpty()) {
            throw new IllegalArgumentException("Le panier est vide");
        }
        
        // Créer la commande
        Commande commande = new Commande();
        commande.setUser(user);
        commande.setMontantTotal(panier.getTotal());
        commande.setAdresseLivraison(adresseLivraison);
        commande.setNotes(notes);
        commande.setStatut(StatutCommande.EN_ATTENTE);
        
        // Ajouter les items
        for (PanierItem panierItem : panier.getItems()) {
            Produit produit = panierItem.getProduit();
            
            // Vérifier le stock
            if (produit.getQuantite() < panierItem.getQuantite()) {
                throw new IllegalStateException(
                    "Stock insuffisant pour " + produit.getNom()
                );
            }
            
            // Créer l'item de commande
            CommandeItem item = new CommandeItem(
                produit,
                panierItem.getQuantite(),
                produit.getPrixVente()
            );
            commande.addItem(item);
            
            // Déduire du stock
            produit.setQuantite(produit.getQuantite() - panierItem.getQuantite());
            produitService.updateProduit(produit.getId(), produit);
        }
        
        return commandeRepository.save(commande);
    }
    
    /**
     * Récupérer toutes les commandes d'un utilisateur (avec items chargés)
     */
    @Transactional(readOnly = true)
    public List<Commande> getCommandesByUserId(Long userId) {
        return commandeRepository.findByUserIdOrderByDateCreationDesc(userId);
    }
    
    /**
     * Récupérer une commande par ID (avec items chargés)
     */
    @Transactional(readOnly = true)
    public Optional<Commande> getCommandeById(Long id) {
        return commandeRepository.findByIdWithItems(id);
    }
    
    /**
     * Annuler une commande
     */
    @Transactional
    public boolean annulerCommande(Commande commande) {
        if (!commande.peutEtreAnnulee()) {
            return false;
        }
        
        // Recharger la commande avec ses items si nécessaire
        Commande commandeAvecItems = commandeRepository.findByIdWithItems(commande.getId())
            .orElseThrow(() -> new IllegalArgumentException("Commande introuvable"));
        
        // Remettre les produits en stock
        for (CommandeItem item : commandeAvecItems.getItems()) {
            Produit produit = item.getProduit();
            produit.setQuantite(produit.getQuantite() + item.getQuantite());
            produitService.updateProduit(produit.getId(), produit);
        }
        
        commandeAvecItems.setStatut(StatutCommande.ANNULEE);
        commandeRepository.save(commandeAvecItems);
        return true;
    }
    
    /**
     * Changer le statut d'une commande
     */
    @Transactional
    public void changerStatut(Long commandeId, StatutCommande nouveauStatut) {
        Optional<Commande> optCommande = commandeRepository.findByIdWithItems(commandeId);
        if (optCommande.isPresent()) {
            Commande commande = optCommande.get();
            commande.setStatut(nouveauStatut);
            
            if (nouveauStatut == StatutCommande.LIVREE) {
                commande.setDateLivraison(new Date());
            }
            
            commandeRepository.save(commande);
        }
    }
    
    /**
     * Compter les commandes d'un utilisateur
     */
    @Transactional(readOnly = true)
    public long countCommandesByUserId(Long userId) {
        return commandeRepository.countByUserId(userId);
    }
}