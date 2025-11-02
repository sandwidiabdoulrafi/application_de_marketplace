package com.learnjava.project.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.learnjava.project.models.Commande;
import com.learnjava.project.models.StatutCommande;

@Repository
public interface CommandeRepository extends JpaRepository<Commande, Long> {
    
    
    @Query("SELECT c FROM Commande c LEFT JOIN FETCH c.items WHERE c.user.id = :userId ORDER BY c.dateCreation DESC")
    List<Commande> findByUserIdOrderByDateCreationDesc(@Param("userId") Long userId);
    
    
    @Query("SELECT c FROM Commande c LEFT JOIN FETCH c.items WHERE c.id = :id")
    Optional<Commande> findByIdWithItems(@Param("id") Long id);
    
    List<Commande> findByUserIdAndStatutOrderByDateCreationDesc(Long userId, StatutCommande statut);
    
    long countByUserId(Long userId);
}