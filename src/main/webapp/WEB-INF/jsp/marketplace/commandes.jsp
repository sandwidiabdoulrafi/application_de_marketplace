<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="bg-gray-100 min-h-screen p-6">

    <!-- En-tête -->
    <div class="flex items-center justify-between mb-8">
        <h1 class="text-3xl font-bold text-gray-800">
            <i class="fas fa-box mr-2 text-blue-600"></i> Mes Commandes
        </h1>
        <a href="?page=marketplace/catalogue" 
            class="bg-blue-600 hover:bg-blue-700 text-white py-2 px-5 rounded-lg shadow transition-all duration-200">
            <i class="fas fa-arrow-left mr-2"></i> Retour au catalogue
        </a>
    </div>

    <div class="max-w-7xl mx-auto">
        <!-- Messages Flash -->
        <c:if test="${not empty success}">
            <div class="mb-4 p-4 bg-green-100 border border-green-400 text-green-700 rounded-lg flex items-center gap-3">
                <i class="fas fa-check-circle"></i>
                <span>${success}</span>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="mb-4 p-4 bg-red-100 border border-red-400 text-red-700 rounded-lg flex items-center gap-3">
                <i class="fas fa-exclamation-circle"></i>
                <span>${error}</span>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${empty commandes}">
                <!-- Aucune commande -->
                <div class="text-center py-16 bg-white rounded-2xl shadow-lg">
                    <div class="w-32 h-32 mx-auto mb-6 bg-gray-100 rounded-full flex items-center justify-center">
                        <i class="fas fa-box-open text-6xl text-gray-400"></i>
                    </div>
                    <h2 class="text-2xl font-bold text-gray-900 mb-2">Aucune commande</h2>
                    <p class="text-gray-600 mb-6">Vous n'avez pas encore passé de commande</p>
                    <a href="?page=marketplace/catalogue" class="inline-flex items-center gap-2 px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors">
                        <i class="fas fa-shopping-bag"></i>
                        Découvrir le catalogue
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <!-- Filtres -->
                <div class="bg-white rounded-xl shadow-md p-4 mb-6">
                    <div class="flex flex-wrap items-center gap-3">
                        <button class="filter-btn active bg-blue-600 text-white px-4 py-2 rounded-lg font-medium transition-colors" data-status="all">
                            Toutes
                        </button>
                        <button class="filter-btn bg-gray-100 text-gray-700 hover:bg-gray-200 px-4 py-2 rounded-lg font-medium transition-colors" data-status="EN_ATTENTE">
                            <i class="fas fa-clock text-yellow-500"></i> En attente
                        </button>
                        <button class="filter-btn bg-gray-100 text-gray-700 hover:bg-gray-200 px-4 py-2 rounded-lg font-medium transition-colors" data-status="CONFIRMEE">
                            <i class="fas fa-check text-blue-500"></i> Confirmées
                        </button>
                        <button class="filter-btn bg-gray-100 text-gray-700 hover:bg-gray-200 px-4 py-2 rounded-lg font-medium transition-colors" data-status="EXPEDIEE">
                            <i class="fas fa-truck text-purple-500"></i> Expédiées
                        </button>
                        <button class="filter-btn bg-gray-100 text-gray-700 hover:bg-gray-200 px-4 py-2 rounded-lg font-medium transition-colors" data-status="LIVREE">
                            <i class="fas fa-check-circle text-green-500"></i> Livrées
                        </button>
                        <button class="filter-btn bg-gray-100 text-gray-700 hover:bg-gray-200 px-4 py-2 rounded-lg font-medium transition-colors" data-status="ANNULEE">
                            <i class="fas fa-times-circle text-red-500"></i> Annulées
                        </button>
                    </div>
                </div>

                <!-- Liste des commandes -->
                <div class="space-y-4">
                    <c:forEach items="${commandes}" var="commande">
                        <div class="commande-card bg-white rounded-xl shadow-md hover:shadow-xl transition-shadow overflow-hidden" data-status="${commande.statut}">
                            <div class="p-6">
                                <!-- En-tête de la commande -->
                                <div class="flex flex-wrap items-center justify-between gap-4 mb-4">
                                    <div class="flex items-center gap-4">
                                        <div class="w-12 h-12 bg-gradient-to-r from-blue-500 to-purple-600 rounded-lg flex items-center justify-center text-white font-bold">
                                            <i class="fas fa-box"></i>
                                        </div>
                                        <div>
                                            <h3 class="text-lg font-bold text-gray-900">Commande #${commande.id}</h3>
                                            <p class="text-sm text-gray-600">
                                                <i class="far fa-calendar mr-1"></i>
                                                <fmt:formatDate value="${commande.dateCreation}" pattern="dd MMM yyyy à HH:mm"/>
                                            </p>
                                        </div>
                                    </div>

                                    <!-- Statut -->
                                    <c:choose>
                                        <c:when test="${commande.statut == 'EN_ATTENTE'}">
                                            <span class="px-4 py-2 bg-yellow-100 text-yellow-700 rounded-full text-sm font-medium">
                                                <i class="fas fa-clock mr-1"></i> En attente
                                            </span>
                                        </c:when>
                                        <c:when test="${commande.statut == 'CONFIRMEE'}">
                                            <span class="px-4 py-2 bg-blue-100 text-blue-700 rounded-full text-sm font-medium">
                                                <i class="fas fa-check mr-1"></i> Confirmée
                                            </span>
                                        </c:when>
                                        <c:when test="${commande.statut == 'EXPEDIEE'}">
                                            <span class="px-4 py-2 bg-purple-100 text-purple-700 rounded-full text-sm font-medium">
                                                <i class="fas fa-truck mr-1"></i> Expédiée
                                            </span>
                                        </c:when>
                                        <c:when test="${commande.statut == 'LIVREE'}">
                                            <span class="px-4 py-2 bg-green-100 text-green-700 rounded-full text-sm font-medium">
                                                <i class="fas fa-check-circle mr-1"></i> Livrée
                                            </span>
                                        </c:when>
                                        <c:when test="${commande.statut == 'ANNULEE'}">
                                            <span class="px-4 py-2 bg-red-100 text-red-700 rounded-full text-sm font-medium">
                                                <i class="fas fa-times-circle mr-1"></i> Annulée
                                            </span>
                                        </c:when>
                                    </c:choose>
                                </div>

                                <!-- Détails de la commande -->
                                <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-4 p-4 bg-gray-50 rounded-lg">
                                    <div>
                                        <p class="text-sm text-gray-600 mb-1">Articles</p>
                                        <p class="text-lg font-bold text-gray-900">${commande.nombreArticles} article(s)</p>
                                    </div>
                                    <div>
                                        <p class="text-sm text-gray-600 mb-1">Montant total</p>
                                        <p class="text-lg font-bold text-blue-600">
                                            <fmt:formatNumber value="${commande.montantTotal}" type="currency" currencySymbol="FCFA"/>
                                        </p>
                                    </div>
                                    <div>
                                        <p class="text-sm text-gray-600 mb-1">Adresse de livraison</p>
                                        <p class="text-sm font-medium text-gray-900 truncate" title="${commande.adresseLivraison}">
                                            ${commande.adresseLivraison}
                                        </p>
                                    </div>
                                </div>

                                <!-- Aperçu des produits -->
                                <div class="mb-4">
                                    <p class="text-sm font-medium text-gray-700 mb-2">Produits commandés :</p>
                                    <div class="flex flex-wrap gap-2">
                                        <c:forEach items="${commande.items}" var="item" varStatus="status">
                                            <c:if test="${status.index < 3}">
                                                <div class="flex items-center gap-2 px-3 py-2 bg-white border border-gray-200 rounded-lg">
                                                    <span class="text-sm text-gray-700">${item.produit.nom}</span>
                                                    <span class="text-xs text-gray-500">×${item.quantite}</span>
                                                </div>
                                            </c:if>
                                        </c:forEach>
                                        <c:if test="${commande.items.size() > 3}">
                                            <div class="flex items-center px-3 py-2 bg-gray-100 rounded-lg">
                                                <span class="text-sm text-gray-600">+${commande.items.size() - 3} autre(s)</span>
                                            </div>
                                        </c:if>
                                    </div>
                                </div>

                                <!-- Actions -->
                                <div class="flex flex-wrap gap-3 pt-4 border-t">
                                    <a href="/marketplace/index?page=marketplace/commandes/details&commandeId=${commande.id}" 
                                        class="flex-1 min-w-[200px] py-2 text-center border-2 border-blue-600 text-blue-600 rounded-lg hover:bg-blue-50 transition-colors font-medium">
                                        <i class="fas fa-eye mr-2"></i>
                                        Voir les détails
                                    </a>

                                    <c:if test="${commande.statut == 'EN_ATTENTE' || commande.statut == 'CONFIRMEE'}">
                                        <form action="/marketplace/index?page=marketplace/commandes/annuler&commandeId=${commande.id}" method="post" class="flex-1 min-w-[200px]">
                                            <button type="submit" 
                                                    class="w-full py-2 border-2 border-red-600 text-red-600 rounded-lg hover:bg-red-50 transition-colors font-medium">
                                                <i class="fas fa-times mr-2"></i>
                                                Annuler la commande
                                            </button>
                                        </form>
                                    </c:if>

                                    <c:if test="${commande.statut == 'LIVREE'}">
                                        <button class="flex-1 min-w-[200px] py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors font-medium">
                                            <i class="fas fa-star mr-2"></i>
                                            Laisser un avis
                                        </button>
                                    </c:if>

                                    <c:if test="${commande.statut == 'EXPEDIEE'}">
                                        <button class="flex-1 min-w-[200px] py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors font-medium">
                                            <i class="fas fa-truck mr-2"></i>
                                            Suivre le colis
                                        </button>
                                    </c:if>
                                </div>

                                <!-- Timeline de suivi (pour les commandes expédiées ou livrées) -->
                                <c:if test="${commande.statut == 'EXPEDIEE' || commande.statut == 'LIVREE'}">
                                    <div class="mt-4 pt-4 border-t">
                                        <p class="text-sm font-medium text-gray-700 mb-3">Suivi de commande</p>
                                        <div class="flex items-center justify-between relative">
                                            <div class="absolute top-4 left-0 right-0 h-0.5 bg-gray-200"></div>
                                            <div class="absolute top-4 left-0 h-0.5 bg-green-500 transition-all duration-500" 
                                                
                                                >
                                                <!-- style="width: ${commande.statut == 'LIVREE' ? '100%' : '66%'}" -->
                                            </div>
                                            
                                            <div class="flex flex-col items-center z-10">
                                                <div class="w-8 h-8 bg-green-500 rounded-full flex items-center justify-center text-white mb-2 shadow-lg">
                                                    <i class="fas fa-check text-sm"></i>
                                                </div>
                                                <span class="text-xs text-gray-600 font-medium">Confirmée</span>
                                            </div>
                                            
                                            <div class="flex flex-col items-center z-10">
                                                <div class="w-8 h-8 ${commande.statut == 'LIVREE' || commande.statut == 'EXPEDIEE' ? 'bg-green-500' : 'bg-gray-200'} rounded-full flex items-center justify-center text-white mb-2 shadow-lg transition-all duration-500">
                                                    <i class="fas fa-truck text-sm"></i>
                                                </div>
                                                <span class="text-xs text-gray-600 font-medium">Expédiée</span>
                                            </div>
                                            
                                            <div class="flex flex-col items-center z-10">
                                                <div class="w-8 h-8 ${commande.statut == 'LIVREE' ? 'bg-green-500' : 'bg-gray-200'} rounded-full flex items-center justify-center text-white mb-2 shadow-lg transition-all duration-500">
                                                    <i class="fas fa-home text-sm"></i>
                                                </div>
                                                <span class="text-xs text-gray-600 font-medium">Livrée</span>
                                            </div>
                                        </div>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- JavaScript pour les filtres -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const filterButtons = document.querySelectorAll('.filter-btn');
    const commandeCards = document.querySelectorAll('.commande-card');
    
    filterButtons.forEach(button => {
        button.addEventListener('click', function() {
            const status = this.dataset.status;
            
            // Mettre à jour les styles des boutons
            filterButtons.forEach(btn => {
                btn.classList.remove('active', 'bg-blue-600', 'text-white');
                btn.classList.add('bg-gray-100', 'text-gray-700', 'hover:bg-gray-200');
            });
            
            this.classList.remove('bg-gray-100', 'text-gray-700', 'hover:bg-gray-200');
            this.classList.add('active', 'bg-blue-600', 'text-white');
            
            // Filtrer les commandes avec animation
            commandeCards.forEach(card => {
                if (status === 'all' || card.dataset.status === status) {
                    card.style.display = 'block';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'translateY(0)';
                    }, 10);
                } else {
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(-10px)';
                    setTimeout(() => {
                        card.style.display = 'none';
                    }, 300);
                }
            });
        });
    });
    
    // Initialiser les styles de transition
    commandeCards.forEach(card => {
        card.style.transition = 'opacity 0.3s ease, transform 0.3s ease';
    });
});
</script>

<style>
/* Animation au survol des cartes */
.commande-card:hover {
    transform: translateY(-2px);
}

/* Animation pour les messages flash */
@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

[class*="bg-green-100"],
[class*="bg-red-100"] {
    animation: slideIn 0.3s ease;
}
</style>