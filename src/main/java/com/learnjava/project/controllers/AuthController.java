package com.learnjava.project.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.learnjava.project.models.Utilisateur;
import com.learnjava.project.services.UtilisateurService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    @Autowired
    private UtilisateurService utilisateurService;

    // Afficher le formulaire de login
    @GetMapping("/login")
    public String loginForm(@RequestParam(required = false) String error, Model model) {
        if(error != null) model.addAttribute("error", error);
        return "auth/login"; 
    }

    // Traiter le login
    @PostMapping("/login")
    public String login(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        Utilisateur user = utilisateurService.login(email, password);
        if(user == null) {
            model.addAttribute("error", "Email ou mot de passe incorrect");
            return "auth/login"; 
        }

        

        session.setAttribute("utilisateurConnecte", user);

        if ("VENDEUR".equals(user.getRole())) {
            return "redirect:/index";
        }
    
        if ("ACHETEUR".equals(user.getRole())) {
            return "redirect:/marketplace/index?page=marketplace/catalogue";
        }
    
        // Si aucun rôle ne correspond
        model.addAttribute("error", "Rôle utilisateur non reconnu");
        return "auth/login";
        
    }

    // Afficher le formulaire d'inscription
    @GetMapping("/signup")
    public String signupForm(@RequestParam(required = false) String error, Model model) {
        if(error != null) model.addAttribute("error", error);
        return "auth/signup"; 
    }

    // Traiter l'inscription
    @PostMapping("/signup")
    public String signup(
            @RequestParam String nom,
            @RequestParam String prenom,
            @RequestParam String email,
            @RequestParam String password,
            @RequestParam String role,
            HttpSession session,
            Model model) {
    
        if(utilisateurService.existsByEmail(email)) {
            model.addAttribute("error", "Email déjà utilisé");
            return "auth/signup"; 
        }
    
        Utilisateur user = utilisateurService.createUser(nom, prenom, email, password, role);
        session.setAttribute("utilisateurConnecte", user);
    
        return "redirect:/login";
    }
    

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
