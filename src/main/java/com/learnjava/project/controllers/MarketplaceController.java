package com.learnjava.project.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.learnjava.project.models.Produit;
import com.learnjava.project.services.ProduitService;

@Controller
@RequestMapping("/marketplace")
public class MarketplaceController {

    @Autowired
    private ProduitService produitService;

    // Page d’accueil publique  (dashboard)

    @GetMapping("/")
    public String accueilMarket(Model model) {
        List<Produit> produits = produitService.getAllProduits();
        model.addAttribute("produits", produits);
        return "marketplace/index";
    }



    //  // Catalogue des produits
    // @GetMapping("/catalogue")
    // public String catalogue(Model model) {
    //     List<Produit> produits = produitService.getAllProduits();
    //     model.addAttribute("produits", produits);
    //     return "marketplace/catalogue";
    // }

    // @GetMapping("/catalogue")
    // public String catalogue(@RequestParam(required = false) String q, Model model) {
    //     List<Produit> produits;
    //     if (q != null && !q.isEmpty()) {
    //         produits = produitService.searchProduitsByNom(q);
    //         model.addAttribute("search", q);
    //     } else {
    //         produits = produitService.getAllProduits();
    //     }
    //     model.addAttribute("produits", produits);
    //     return "marketplace/catalogue";
    // }
    @GetMapping("/catalogue")
    public String catalogue(@RequestParam(required = false) String q, Model model) {
        List<Produit> produits;
        if (q != null && !q.isEmpty()) {
            produits = produitService.searchProduitsByNom(q);
            model.addAttribute("search", q);
        } else {
            produits = produitService.getAllProduits();
        }
        model.addAttribute("produits", produits);
        return "marketplace/catalogue";
    }


        

    @GetMapping("/produit/details")
    public String detailsProduitImport(@RequestParam Long id, Model model) {
        Produit produit = produitService.getProduitById(id).orElse(null);
        if (produit == null) {
            model.addAttribute("errorMessage", "Produit introuvable");
            return "marketplace/catalogue";
        }
        model.addAttribute("produit", produit);
        return "marketplace/details"; 
    }


    // Recherche par nom
    @GetMapping("/recherche")
    public String rechercherProduit(@RequestParam String q, Model model) {
        List<Produit> produits = produitService.searchProduitsByNom(q);
        model.addAttribute("produits", produits);
        model.addAttribute("search", q);
        return "marketplace/catalogue";
    }

    // Panier
    @GetMapping("/panier")
    public String panier() {
        return "marketplace/panier";
    }

    // Profil utilisateur
    @GetMapping("/profil")
    public String profil() {
        return "marketplace/profil";
    }
}
