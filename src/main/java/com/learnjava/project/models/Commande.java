package com.learnjava.project.models;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Entity
@Table(name = "commandes")
public class Commande {
    
    @Id 
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private Utilisateur user;
    
    @Column(nullable = false)
    private Double montantTotal;
    
    @Column(nullable = false)
    @Enumerated(EnumType.STRING)
    private StatutCommande statut = StatutCommande.EN_ATTENTE;
    
    @Column(nullable = false, length = 500)
    private String adresseLivraison;
    
    @Column(length = 1000)
    private String notes;
    
    @Temporal(TemporalType.TIMESTAMP)
    private Date dateCreation;
    
    @Temporal(TemporalType.TIMESTAMP)
    private Date dateModification;
    
    @Temporal(TemporalType.TIMESTAMP)
    private Date dateLivraison;
    
    @OneToMany(mappedBy = "commande", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<CommandeItem> items = new ArrayList<>();
    
    // Constructeurs
    public Commande() {
        this.dateCreation = new Date();
        this.dateModification = new Date();
    }
    
    public Commande(Utilisateur user, Double montantTotal, String adresseLivraison) {
        this();
        this.user = user;
        this.montantTotal = montantTotal;
        this.adresseLivraison = adresseLivraison;
    }
    
    // Getters et Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public Utilisateur getUser() {
        return user;
    }
    
    public void setUser(Utilisateur user) {
        this.user = user;
    }
    
    public Double getMontantTotal() {
        return montantTotal;
    }
    
    public void setMontantTotal(Double montantTotal) {
        this.montantTotal = montantTotal;
        this.dateModification = new Date();
    }
    
    public StatutCommande getStatut() {
        return statut;
    }
    
    public void setStatut(StatutCommande statut) {
        this.statut = statut;
        this.dateModification = new Date();
    }
    
    public String getAdresseLivraison() {
        return adresseLivraison;
    }
    
    public void setAdresseLivraison(String adresseLivraison) {
        this.adresseLivraison = adresseLivraison;
    }
    
    public String getNotes() {
        return notes;
    }
    
    public void setNotes(String notes) {
        this.notes = notes;
    }
    
    public Date getDateCreation() {
        return dateCreation;
    }
    
    public void setDateCreation(Date dateCreation) {
        this.dateCreation = dateCreation;
    }
    
    public Date getDateModification() {
        return dateModification;
    }
    
    public void setDateModification(Date dateModification) {
        this.dateModification = dateModification;
    }
    
    public Date getDateLivraison() {
        return dateLivraison;
    }
    
    public void setDateLivraison(Date dateLivraison) {
        this.dateLivraison = dateLivraison;
    }
    
    public List<CommandeItem> getItems() {
        return items;
    }
    
    public void setItems(List<CommandeItem> items) {
        this.items = items;
    }
    
    // Méthodes utiles
    public int getNombreArticles() {
        return items.stream()
                .mapToInt(CommandeItem::getQuantite)
                .sum();
    }
    
    public void addItem(CommandeItem item) {
        items.add(item);
        item.setCommande(this);
    }
    
    public boolean peutEtreAnnulee() {
        return statut == StatutCommande.EN_ATTENTE || 
               statut == StatutCommande.CONFIRMEE;
    }
    
    @Override
    public String toString() {
        return "Commande{" +
                "id=" + id +
                ", statut=" + statut +
                ", montantTotal=" + montantTotal +
                ", nombreArticles=" + getNombreArticles() +
                '}';
    }
}