package com.learnjava.project.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.learnjava.project.models.Commande;
import com.learnjava.project.models.Panier;
import com.learnjava.project.models.Produit;
import com.learnjava.project.models.Utilisateur;
import com.learnjava.project.services.CommandeService;
import com.learnjava.project.services.PanierService;
import com.learnjava.project.services.ProduitService;
import com.learnjava.project.services.UtilisateurService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/marketplace")
public class MarketplaceController {

    @Autowired
    private ProduitService produitService;

    @Autowired
    private CommandeService commandeService;

    @Autowired
    private UtilisateurService utilisateurService;

    @Autowired
    private PanierService panierService;

    // Méthode utilitaire pour ajouter le nombre d'articles du panier dans le model
    private void addPanierToModel(HttpSession session, Model model) {
        Utilisateur user = (Utilisateur) session.getAttribute("utilisateurConnecte");
        Panier panier = panierService.getPanierForUser(user);
        model.addAttribute("nombreArticlesPanier", panier.getNombreArticles());
    }

    // Page d’accueil principale : gère catalogue, panier, commandes, produit/details, profil, etc.
    
    @RequestMapping(value = "/index", method = {RequestMethod.GET, RequestMethod.POST})
    public String accueilMarket(
            HttpSession session,
            Model model,
            HttpServletRequest request,
            @RequestParam(value = "page", required = false) String page,
            @RequestParam(value = "produitId", required = false) Long produitId,
            @RequestParam(value = "commandeId", required = false) Long commandeId,
            @RequestParam(value = "quantite", required = false) Integer quantite,
            @RequestParam(value = "adresseLivraison", required = false) String adresseLivraison,
            @RequestParam(value = "notes", required = false) String notes
    ) {
        Utilisateur user = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (user == null) return "redirect:/login";

        // Valeur par défaut
        if (page == null || page.isEmpty()) page = "marketplace/catalogue";

        switch (page) {

            // ------------------ CATALOGUE ------------------
            case "marketplace/catalogue":
                model.addAttribute("produits", produitService.getAllProduits());
                break;

            // ------------------ PANIER ------------------
            case "marketplace/panier":
                Panier panier = panierService.getPanierForUser(user);
                model.addAttribute("panier", panier);
                model.addAttribute("items", panier.getItems());
                model.addAttribute("total", panier.getTotal());
                model.addAttribute("nombreArticlesPanier", panier.getNombreArticles());
                break;

            case "marketplace/panier/ajouter":
                if (produitId != null) {
                    Produit produit = produitService.getProduitById(produitId).orElse(null);
                    if (produit != null) {
                        panierService.ajouterProduit(user, produit, quantite != null ? quantite : 1);
                        model.addAttribute("success", produit.getNom() + " ajouté au panier");
                    } else {
                        model.addAttribute("error", "Produit introuvable");
                    }
                }
                return "redirect:/marketplace/index?page=marketplace/catalogue";

            case "marketplace/panier/modifier":
                if (produitId != null && quantite != null) {
                    panierService.modifierQuantite(user, produitId, quantite);
                }
                return "redirect:/marketplace/index?page=marketplace/panier";

            case "marketplace/panier/supprimer":
                if (produitId != null) {
                    panierService.supprimerProduit(user, produitId);
                }
                return "redirect:/marketplace/index?page=marketplace/panier";




            case "marketplace/panier/vider":
                panierService.viderPanier(user);
                return "redirect:/marketplace/index?page=marketplace/panier";

            // ------------------ COMMANDES ------------------
            case "marketplace/commandes":
                model.addAttribute("commandes", commandeService.getCommandesByUserId(user.getId()));
                addPanierToModel(session, model);
                break;

            case "marketplace/commandes/details":
                if (commandeId != null) {
                    Commande cmd = commandeService.getCommandeById(commandeId).orElse(null);
                    if (cmd != null && cmd.getUser().getId().equals(user.getId())) {
                        model.addAttribute("commande", cmd);
                        addPanierToModel(session, model);
                    } else {
                        model.addAttribute("error", "Commande introuvable");
                        return "redirect:/marketplace/index?page=marketplace/commande-details";
                    }
                }
                break;

            case "marketplace/commandes/annuler":
                if (commandeId != null) {
                    Commande cmd = commandeService.getCommandeById(commandeId).orElse(null);
                    if (cmd != null && cmd.getUser().getId().equals(user.getId())) {
                        commandeService.annulerCommande(cmd);
                    }
                }
                return "redirect:/marketplace/index?page=marketplace/commandes";

            case "marketplace/commande/passer":
                if (adresseLivraison != null) {
                    Panier p = panierService.getPanierForUser(user);
                    if (!p.getItems().isEmpty()) {
                        commandeService.creerCommande(user, p, adresseLivraison, notes);
                        panierService.viderPanier(user);
                    }
                }
                return "redirect:/marketplace/index?page=marketplace/commandes";

            // ------------------ PRODUIT DETAILS ------------------
            case "marketplace/produit/details":

                case "details":  // si tu gardes ce param.page
                if (produitId != null) {
                    Produit produit = produitService.getProduitById(produitId).orElse(null);
                    if (produit != null) {
                        model.addAttribute("produit", produit);
                    } else {
                        page = "marketplace/catalogue"; // redirection si produit introuvable
                    }
                }
                break;


            // ------------------ PROFIL ------------------
            
            case "marketplace/profil":
                // Rien à charger, les infos viennent de la session
                page = "profil";
                break;

            case "profil/update":

                // Récupérer les valeurs depuis la requête
                String nom = request.getParameter("nom");
                String prenom = request.getParameter("prenom");
                String email = request.getParameter("email");


                // Mise à jour des informations
                user.setNom(nom);
                user.setPrenom(prenom);
                user.setEmail(email);
            
                // Sauvegarder en base de données
                utilisateurService.save(user);
            
                // Mettre à jour la session
                session.setAttribute("utilisateurConnecte", user);
            
                // Redirection simple vers la page profil
                return "redirect:/marketplace/index?page=profil";

            
            case "profil/change-password":
                // Récupérer les valeurs depuis le formulaire
                String oldPassword = request.getParameter("oldPassword");
                String newPassword = request.getParameter("newPassword");
                String confirmPassword = request.getParameter("confirmPassword");

                // Vérification correspondance
                if (!newPassword.equals(confirmPassword)) {
                    model.addAttribute("error", "Les mots de passe ne correspondent pas");
                    page = "profil"; // rester sur la page profil
                    break;
                }

                // Vérification longueur
                if (newPassword.length() < 6) {
                    model.addAttribute("error", "Le mot de passe doit contenir au moins 6 caractères");
                    return "redirect:/marketplace/index?page=profil";
                }

                // Changer le mot de passe
                boolean success = utilisateurService.changePassword(user, oldPassword, newPassword);

                if (success) {
                    // Mettre à jour la session
                    session.setAttribute("utilisateurConnecte", user);
                    model.addAttribute("success", "✓ Mot de passe changé avec succès");
                } else {
                    model.addAttribute("error", "Mot de passe actuel incorrect");
                }

                return "redirect:/marketplace/index?page=profil";

        




            // ------------------ DEFAULT ------------------
            default:
                page = "marketplace/catalogue";
                model.addAttribute("produits", produitService.getAllProduits());
                break;
        }

        model.addAttribute("page", page);
        return "marketplace/index";
    }

    // Profil utilisateur
    @GetMapping("/profil")
    public String profil() {
        return "marketplace/profil";
    }
}
