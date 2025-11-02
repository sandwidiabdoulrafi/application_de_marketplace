package com.learnjava.project.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.learnjava.project.models.Panier;
import com.learnjava.project.models.Utilisateur;

@Repository
public interface PanierRepository extends JpaRepository<Panier, Long> {
    Panier findByUtilisateur(Utilisateur utilisateur);
}
