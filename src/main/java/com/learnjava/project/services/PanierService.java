package com.learnjava.project.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.learnjava.project.models.Panier;
import com.learnjava.project.models.Produit;
import com.learnjava.project.models.Utilisateur;
import com.learnjava.project.repository.PanierRepository;

@Service
@Transactional
public class PanierService {

    @Autowired
    private PanierRepository panierRepository;

    /**
     * Récupérer le panier depuis la base (ou créer un nouveau)
     */
    public Panier getPanierForUser(Utilisateur user) {
        Panier panier = panierRepository.findByUtilisateur(user);
        if (panier == null) {
            panier = new Panier();
            panier.setUtilisateur(user);
            panier = panierRepository.save(panier);
        }
        return panier;
    }

    /**
     * Ajouter un produit au panier
     */
    public void ajouterProduit(Utilisateur user, Produit produit, int quantite) {
        Panier panier = getPanierForUser(user);
        panier.ajouterProduit(produit, quantite);
        panierRepository.save(panier);
    }

    /**
     * Modifier la quantité d'un produit
     */
    public void modifierQuantite(Utilisateur user, Long produitId, int quantite) {
        Panier panier = getPanierForUser(user);
        panier.modifierQuantite(produitId, quantite);
        panierRepository.save(panier);
    }

    /**
     * Supprimer un produit du panier
     */
    public void supprimerProduit(Utilisateur user, Long produitId) {
        Panier panier = getPanierForUser(user);
        panier.supprimerProduit(produitId);
        panierRepository.save(panier);
    }

    /**
     * Vider complètement le panier
     */
    public void viderPanier(Utilisateur user) {
        Panier panier = getPanierForUser(user);
        panier.vider();
        panierRepository.save(panier);
    }
}