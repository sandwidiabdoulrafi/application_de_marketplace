package com.learnjava.project.services;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.learnjava.project.models.Produit;
import com.learnjava.project.models.Utilisateur;
import com.learnjava.project.repository.ProduitRepository;

@Service
public class ProduitService {

    @Autowired
    private ProduitRepository produitRepository;

    // =====================================================
    // --- FONCTIONNALITÉS ACHETEUR ---
    // =====================================================

    // ➤ Liste de tous les produits disponibles
    public List<Produit> getAllProduits() {
        return produitRepository.findAll();
    }

    // ➤ Recherche globale par nom
    public List<Produit> searchProduitsByNom(String nom) {
        return produitRepository.findByNomContainingIgnoreCase(nom);
    }

    // ➤ Filtrage par prix (min, max)
    public List<Produit> getProduitsByPrixRange(Double prixMin, Double prixMax) {
        return produitRepository.findByPrixVenteBetween(prixMin, prixMax);
    }

    // ➤ Consulter les détails d’un produit
    public Optional<Produit> getProduitById(Long id) {
        return produitRepository.findById(id);
    }

    // =====================================================
    // --- FONCTIONNALITÉS VENDEUR ---
    // =====================================================

    // ➤ Lister les produits d’un vendeur
    public List<Produit> getProduitsByVendeur(Long vendeurId) {
        return produitRepository.findByVendeurId(vendeurId);
    }

    // ➤ Rechercher un produit par nom pour un vendeur
    public List<Produit> searchProduitsByVendeurAndNom(Long vendeurId, String nom) {
        return produitRepository.findByVendeurIdAndNomContainingIgnoreCase(vendeurId, nom);
    }

    // ➤ Produits en rupture de stock pour un vendeur
    public List<Produit> getProduitsEnRuptureByVendeur(Long vendeurId) {
        return produitRepository.findByVendeurIdAndQuantiteLessThanEqual(vendeurId, 0);
    }
    
    public List<Produit> getProduitsEnAlerteByVendeur(Long vendeurId) {
        return produitRepository.findProduitsEnAlerte(vendeurId);
    }
    
    // ➤ Ajouter un produit pour un vendeur
    public Produit saveProduitForVendeur(Produit produit, Utilisateur vendeur) {
        produit.setVendeur(vendeur);
        return produitRepository.save(produit);
    }

    // ➤ Modifier un produit (avec vérification d’autorisation)
    public Produit updateProduit(Long id, Produit produitDetails, Utilisateur vendeur) {
        Optional<Produit> optionalProduit = produitRepository.findById(id);

        if (optionalProduit.isPresent()) {
            Produit produit = optionalProduit.get();

            // Vérifie que le vendeur connecté est bien propriétaire
            if (!produit.getVendeur().getId().equals(vendeur.getId())) {
                throw new RuntimeException("Vous n'êtes pas autorisé à modifier ce produit.");
            }

            produit.setNom(produitDetails.getNom());
            produit.setDescription(produitDetails.getDescription());
            produit.setQuantite(produitDetails.getQuantite());
            produit.setPrixAchat(produitDetails.getPrixAchat());
            produit.setPrixVente(produitDetails.getPrixVente());
            produit.setSeuilAlerte(produitDetails.getSeuilAlerte());
            produit.setCategorie(produitDetails.getCategorie());
            produit.setImageUrl(produitDetails.getImageUrl());

            return produitRepository.save(produit);
        }

        throw new RuntimeException("Produit non trouvé avec l'ID : " + id);
    }

    // ➤ Supprimer un produit (avec vérification d’autorisation)
    public void deleteProduit(Long id, Utilisateur vendeur) {
        Optional<Produit> optionalProduit = produitRepository.findById(id);

        if (optionalProduit.isPresent()) {
            Produit produit = optionalProduit.get();

            if (!produit.getVendeur().getId().equals(vendeur.getId())) {
                throw new RuntimeException("Vous n'êtes pas autorisé à supprimer ce produit.");
            }

            produitRepository.delete(produit);
        } else {
            throw new RuntimeException("Produit non trouvé avec l'ID : " + id);
        }
    }

    
    public Produit updateProduit(Long id, Produit produitDetails) {
        Optional<Produit> optionalProduit = produitRepository.findById(id);
        
        if (optionalProduit.isPresent()) {
            Produit produit = optionalProduit.get();
            produit.setNom(produitDetails.getNom());
            produit.setQuantite(produitDetails.getQuantite());
            produit.setPrixAchat(produitDetails.getPrixAchat());
            produit.setPrixVente(produitDetails.getPrixVente());
            produit.setSeuilAlerte(produitDetails.getSeuilAlerte());
            return produitRepository.save(produit);
        }
        
        throw new RuntimeException("Produit non trouvé avec l'ID : " + id);
    }




    // =====================================================
    //--- FONCTIONS GLOBALES (ADMIN OU STATISTIQUES) ---
    // =====================================================

    // ➤ Produits en rupture pour tous les vendeurs
    public List<Produit> getProduitsEnRupture() {
        return produitRepository.findProduitsEnAlerte();
    }

    // ➤ Sauvegarde générique (si besoin)
    public Produit saveProduit(Produit produit) {
        return produitRepository.save(produit);
    }
}
