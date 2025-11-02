package com.learnjava.project.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.learnjava.project.models.Utilisateur;
import com.learnjava.project.repository.UtilisateurRepository;

@Service
public class UtilisateurService {

    @Autowired
    private UtilisateurRepository utilisateurRepository;

    // Connexion
    public Utilisateur login(String email, String password) {
        Utilisateur user = utilisateurRepository.findByEmail(email);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    // Vérifier si un email existe déjà
    public boolean existsByEmail(String email) {
        return utilisateurRepository.findByEmail(email) != null;
    }

    // Créer un nouvel utilisateur
    public Utilisateur createUser(String nom, String prenom, String email, String password, String role) {
        Utilisateur user = new Utilisateur();
        user.setNom(nom);
        user.setPrenom(prenom);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);
        return utilisateurRepository.save(user); 
    }

    // Récupérer un utilisateur par email
    public Utilisateur getByEmail(String email) {
        return utilisateurRepository.findByEmail(email);
    }

    // ✅ Sauvegarder/Mettre à jour un utilisateur
    public Utilisateur save(Utilisateur utilisateur) {
        return utilisateurRepository.save(utilisateur);
    }

    // ✅ Récupérer un utilisateur par ID
    public Utilisateur getById(Long id) {
        return utilisateurRepository.findById(id).orElse(null);
    }

    // ✅ Vérifier et changer le mot de passe
    public boolean changePassword(Utilisateur user, String oldPassword, String newPassword) {
        if (user.getPassword().equals(oldPassword)) {
            user.setPassword(newPassword);
            utilisateurRepository.save(user);
            return true;
        }
        return false;
    }
}