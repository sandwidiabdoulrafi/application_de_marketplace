package com.learnjava.project.models;

import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "panier")
public class Panier {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne
    private Utilisateur utilisateur;

    @OneToMany(mappedBy="panier", cascade=CascadeType.ALL, orphanRemoval=true, fetch = FetchType.EAGER)
    private List<PanierItem> items = new ArrayList<>();

    public Panier() {}

    // Getters / Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Utilisateur getUtilisateur() { return utilisateur; }
    public void setUtilisateur(Utilisateur utilisateur) { this.utilisateur = utilisateur; }

    public List<PanierItem> getItems() { return items; }
    public void setItems(List<PanierItem> items) { this.items = items; }

    
    public void ajouterProduit(Produit produit, int quantite) {
        PanierItem existingItem = items.stream()
            .filter(item -> item.getProduit().getId().equals(produit.getId()))
            .findFirst()
            .orElse(null);
        
        if(existingItem != null) {
            existingItem.setQuantite(existingItem.getQuantite() + quantite);
        } else {
            
            PanierItem newItem = new PanierItem(produit, quantite, this);
            items.add(newItem);
        }
    }

    // Modifier quantité
    public void modifierQuantite(Long produitId, int quantite) {
        items.stream()
            .filter(item -> item.getProduit().getId().equals(produitId))
            .findFirst()
            .ifPresent(item -> item.setQuantite(quantite));
    }

    // Supprimer produit
    public void supprimerProduit(Long produitId) {
        items.removeIf(item -> item.getProduit().getId().equals(produitId));
    }

    // Vider panier
    public void vider() {
        items.clear();
    }

    // Total
    public double getTotal() {
        return items.stream()
            .mapToDouble(PanierItem::getSousTotal)
            .sum();
    }

    // Nombre articles
    public int getNombreArticles() {
        return items.stream()
            .mapToInt(PanierItem::getQuantite)
            .sum();
    }
}