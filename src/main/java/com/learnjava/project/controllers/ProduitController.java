package com.learnjava.project.controllers;

import java.util.List;
import java.util.Optional;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.learnjava.project.models.Produit;
import com.learnjava.project.models.Utilisateur;
import com.learnjava.project.services.ProduitService;
import com.learnjava.project.services.UtilisateurService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
@RequestMapping("/")
public class ProduitController {

    private static final Logger logger = LoggerFactory.getLogger(ProduitController.class);

    @Autowired
    private ProduitService produitService;

    @Autowired
    private UtilisateurService utilisateurService;

    // 🏠Page d'accueil
    @GetMapping("/index")
    public String index(HttpSession session) {
        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";
        return "index";
    }
    

    // Liste des produits 
    @GetMapping("/produits/liste")
    public String listeProduits(Model model, HttpSession session,
                                @RequestParam(required = false) String search,
                                @RequestParam(required = false) Integer seuil) {

        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";

        List<Produit> produits;

        if (search != null && !search.trim().isEmpty()) {
            produits = produitService.searchProduitsByVendeurAndNom(vendeur.getId(), search);
            model.addAttribute("search", search);
        } else if (seuil != null) {
            produits = produitService.getProduitsEnRuptureByVendeur(vendeur.getId());
            model.addAttribute("seuil", seuil);
        } else {
            produits = produitService.getProduitsByVendeur(vendeur.getId());
        }

        model.addAttribute("produits", produits);
        return "produits/liste";
    }

    // Produits en alerte
    @GetMapping("/produits/alerte")
    public String afficheAlertPage(Model model, HttpSession session) {
        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";

        List<Produit> produitsEnAlerte = produitService.getProduitsEnAlerteByVendeur(vendeur.getId());
        if (produitsEnAlerte.isEmpty()) {
            model.addAttribute("errorMessage", "Aucun produit en alerte.");
        } else {
            model.addAttribute("produits", produitsEnAlerte);
        }

        return "produits/alerte";
    }

    // ➕ Formulaire d’ajout
    @GetMapping("/produits/ajouter")
    public String afficherFormulaireAjout(Model model) {
        model.addAttribute("produit", new Produit());
        return "produits/ajouter";
    }

    @PostMapping("/produits/ajouter")
    public String ajouterProduit(
            @Valid @ModelAttribute Produit produit,
            BindingResult result,
            @RequestParam(value = "imageFile", required = false) MultipartFile imageFile,
            @RequestParam(value = "imageOption", required = false) String imageOption,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Formulaire invalide");
            return "redirect:/?page=/produits/ajouter";
        }

        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";

        try {
            // Gestion de l'image
            if ("upload".equals(imageOption) && imageFile != null && !imageFile.isEmpty()) {
                
                produit.setImageUrl(imageFile.getOriginalFilename());
                
            } else if ("url".equals(imageOption) && produit.getImageUrl() != null) {
                produit.setImageUrl(imageOption);
            }

            produitService.saveProduitForVendeur(produit, vendeur);

            redirectAttributes.addFlashAttribute("successMessage",
                    "Produit '" + produit.getNom() + "' ajouté avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Erreur lors de l’ajout du produit : " + e.getMessage());
        }

        return "redirect:/?page=/produits/ajouter";
    }



    // ✏️ Formulaire de modification
    @GetMapping("/produits/modifier/{id}")
    public String afficherFormulaireModification(@PathVariable Long id, Model model, HttpSession session) {
        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";

        Optional<Produit> produitOpt = produitService.getProduitById(id);
        if (produitOpt.isEmpty() || !produitOpt.get().getVendeur().getId().equals(vendeur.getId())) {
            return "redirect:/produits/liste";
        }

        model.addAttribute("produit", produitOpt.get());
        return "produits/modifier";
    }

    @PostMapping("/produits/modifier")
    public String modifierProduit(@Valid @ModelAttribute Produit produit, BindingResult result,
                                HttpSession session, Model model, RedirectAttributes redirectAttributes) {

        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";

        if (result.hasErrors()) {
            // On renvoie directement la vue du formulaire avec les erreurs
            model.addAttribute("produit", produit);
            return "produits/modifier"; // <-- ne pas rediriger
        }

        produitService.updateProduit(produit.getId(), produit, vendeur);
        redirectAttributes.addFlashAttribute("successMessage",
                "Produit '" + produit.getNom() + "' modifié avec succès !");
        return "redirect:/index?page=produits/liste"; // redirection uniquement après succès
    }


    // ❌ Suppression d’un produit
    @PostMapping("/produits/supprimer/{id}")
    public String supprimerProduit(@PathVariable Long id, HttpSession session, RedirectAttributes redirectAttributes) {
        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";

        Optional<Produit> produit = produitService.getProduitById(id);
        if (produit.isPresent() && produit.get().getVendeur().getId().equals(vendeur.getId())) {
            produitService.deleteProduit(id, vendeur);
            redirectAttributes.addFlashAttribute("successMessage",
                    "Produit '" + produit.get().getNom() + "' supprimé avec succès !");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Produit introuvable ou non autorisé.");
        }

        return "redirect:/index?page=produits/liste";
    }

    // 🔍 Détails d’un produit
    @GetMapping("/produits/details/{id}")
    public String voirProduit(@PathVariable Long id, Model model, HttpSession session) {
        Utilisateur vendeur = (Utilisateur) session.getAttribute("utilisateurConnecte");
        if (vendeur == null) return "redirect:/login";

        Optional<Produit> produit = produitService.getProduitById(id);
        if (produit.isPresent() && produit.get().getVendeur().getId().equals(vendeur.getId())) {
            model.addAttribute("produit", produit.get());
        } else {
            model.addAttribute("errorMessage", "Produit introuvable ou accès refusé.");
        }

        return "produits/details";
    }








    //profil


        // ➤ Afficher la page profil
        @GetMapping("/profil")
        public String showProfile(Model model, HttpSession session) {
            Utilisateur user = (Utilisateur) session.getAttribute("utilisateurConnecte");
            if (user == null) {
                return "redirect:/login";
            }
    
            model.addAttribute("user", user);
            return "profil"; // ton JSP: /WEB-INF/jsp/profil.jsp
        }
    
        // ➤ Mettre à jour les informations personnelles
        @PostMapping("/profil/update")
        public String updateProfile(
                RedirectAttributes redirectAttributes,
                @RequestParam String nom,
                @RequestParam String prenom,
                @RequestParam String email,
                HttpSession session,
                Model model) {
    
            Utilisateur user = (Utilisateur) session.getAttribute("utilisateurConnecte");
            if (user == null) {
                return "redirect:/login";
            }
    
            user.setNom(nom);
            user.setPrenom(prenom);
            user.setEmail(email);
            utilisateurService.save(user);
    
            session.setAttribute("utilisateurConnecte", user);
            model.addAttribute("success", "Profil mis à jour avec succès !");
            model.addAttribute("user", user);
    
            redirectAttributes.addFlashAttribute("success", "Profil mis à jour avec succès !");
    return "redirect:/index?page=produits/profil";
        }
    
        // ➤ Changer le mot de passe
        @PostMapping("/profil/change-password")
        public String changePassword(
                @RequestParam String oldPassword,
                @RequestParam String newPassword,
                @RequestParam String confirmPassword,
                HttpSession session,
                Model model) {
    
            Utilisateur user = (Utilisateur) session.getAttribute("utilisateurConnecte");
            if (user == null) {
                return "redirect:/login";
            }
    
            if (!newPassword.equals(confirmPassword)) {
                model.addAttribute("error", "Les mots de passe ne correspondent pas.");
            } else if (newPassword.length() < 6) {
                model.addAttribute("error", "Le nouveau mot de passe doit contenir au moins 6 caractères.");
            } else if (utilisateurService.changePassword(user, oldPassword, newPassword)) {
                model.addAttribute("success", "Mot de passe changé avec succès !");
            } else {
                model.addAttribute("error", "Ancien mot de passe incorrect.");
            }
    
            model.addAttribute("user", user);
            return "redirect:/index?page=produits/profil";
        }
}
