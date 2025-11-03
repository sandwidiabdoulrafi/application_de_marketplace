package com.learnjava.project.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.learnjava.project.models.Produit;

public interface ProduitRepository extends JpaRepository<Produit, Long> {

    //Rechercher par nom (utilisé par les acheteurs)
    List<Produit> findByNomContainingIgnoreCase(String nom);

    //Rechercher les produits d’un vendeur spécifique
    List<Produit> findByVendeurId(Long vendeurId);

    //Rechercher par nom pour un vendeur donné
    List<Produit> findByVendeurIdAndNomContainingIgnoreCase(Long vendeurId, String nom);

    //Produits en rupture (pour un vendeur donné)
    List<Produit> findByVendeurIdAndQuantiteLessThanEqual(Long vendeurId, Integer quantite);

    //Produits dans une fourchette de prix
    List<Produit> findByPrixVenteBetween(Double prixMin, Double prixMax);

    @Query("SELECT p FROM Produit p WHERE p.vendeur.id = :vendeurId AND p.quantite <= p.seuilAlerte")
    List<Produit> findProduitsEnAlerte(@Param("vendeurId") Long vendeurId);


    //Produits en rupture pour admin
    @Query("SELECT p FROM Produit p WHERE p.quantite <= p.seuilAlerte")
    List<Produit> findProduitsEnAlerte();
}
