package com.learnjava.project.models;

import jakarta.persistence.*;

@Entity
public class PanierItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    private Produit produit;

    private int quantite;

    @ManyToOne
    @JoinColumn(name="panier_id")
    private Panier panier;
    

    public PanierItem() {}

    public PanierItem(Produit produit, int quantite, Panier panier) {
        this.produit = produit;
        this.quantite = quantite;
        this.panier = panier;
    }
    public PanierItem(Produit produit, int quantite) {
        this.produit = produit;
        this.quantite = quantite;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Produit getProduit() { return produit; }
    public void setProduit(Produit produit) { this.produit = produit; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public Panier getPanier() { return panier; }
    public void setPanier(Panier panier) { this.panier = panier; }

    // Calcul du sous-total
    public double getSousTotal() {
        return produit.getPrixVente() * quantite;
    }
}
