<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="max-w-7xl mx-auto">
    <!-- Header avec retour -->
    <div class="mb-6">
        <a href="?page=marketplace/commandes" class="inline-flex items-center text-blue-500 hover:text-blue-700 transition-colors">
            <i class="fas fa-arrow-left mr-2"></i>
            Retour à mes commandes
        </a>
    </div>

    <!-- Messages -->
    <c:if test="${not empty error}">
        <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-6 rounded-lg">
            <i class="fas fa-exclamation-circle mr-2"></i>${error}
        </div>
    </c:if>

    <c:if test="${not empty success}">
        <div class="bg-green-100 border-l-4 border-green-500 text-green-700 p-4 mb-6 rounded-lg">
            <i class="fas fa-check-circle mr-2"></i>${success}
        </div>
    </c:if>

    <!-- Contenu principal -->
    <c:if test="${not empty commande}">
        <div class="bg-white rounded-2xl shadow-2xl overflow-hidden">
            <!-- En-tête de la commande -->
            <div class="bg-gradient-to-r from-orange-500 to-red-600 p-8 text-white">
                <div class="flex justify-between items-start">
                    <div>
                        <h1 class="text-3xl font-bold mb-2">
                            <i class="fas fa-receipt mr-3"></i>
                            Commande #${commande.id}
                        </h1>
                        <p class="text-orange-100 flex items-center gap-2">
                            <i class="fas fa-calendar-alt"></i>
                            Passée le <fmt:formatDate value="${commande.dateCreation}" pattern="dd MMMM yyyy 'à' HH:mm" />
                        </p>
                    </div>
                    <div class="text-right">
                        <span class="inline-block px-6 py-3 rounded-full text-lg font-bold
                            ${commande.statut == 'EN_ATTENTE' ? 'bg-yellow-400 text-yellow-900' : ''}
                            ${commande.statut == 'CONFIRMEE' ? 'bg-blue-400 text-blue-900' : ''}
                            ${commande.statut == 'EXPEDIEE' ? 'bg-purple-400 text-purple-900' : ''}
                            ${commande.statut == 'LIVREE' ? 'bg-green-400 text-green-900' : ''}
                            ${commande.statut == 'ANNULEE' ? 'bg-gray-400 text-gray-900' : ''}">
                            <i class="fas fa-circle text-xs mr-2"></i>
                            ${commande.statut}
                        </span>
                    </div>
                </div>
            </div>

            <div class="p-8">
                <!-- Résumé de la commande -->
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
                    <div class="bg-gradient-to-br from-blue-50 to-blue-100 rounded-xl p-6 border-l-4 border-blue-500">
                        <div class="flex items-center gap-4">
                            <div class="w-14 h-14 bg-blue-500 rounded-full flex items-center justify-center">
                                <i class="fas fa-shopping-bag text-white text-xl"></i>
                            </div>
                            <div>
                                <p class="text-sm text-blue-600 font-medium">Articles</p>
                                <p class="text-3xl font-bold text-blue-900">${commande.nombreArticles}</p>
                            </div>
                        </div>
                    </div>

                    <div class="bg-gradient-to-br from-green-50 to-green-100 rounded-xl p-6 border-l-4 border-green-500">
                        <div class="flex items-center gap-4">
                            <div class="w-14 h-14 bg-green-500 rounded-full flex items-center justify-center">
                                <i class="fas fa-money-bill-wave text-white text-xl"></i>
                            </div>
                            <div>
                                <p class="text-sm text-green-600 font-medium">Montant total</p>
                                <p class="text-3xl font-bold text-green-900">
                                    <fmt:formatNumber value="${commande.montantTotal}" pattern="#,##0.00" /> FCFA
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="bg-gradient-to-br from-purple-50 to-purple-100 rounded-xl p-6 border-l-4 border-purple-500">
                        <div class="flex items-center gap-4">
                            <div class="w-14 h-14 bg-purple-500 rounded-full flex items-center justify-center">
                                <i class="fas fa-truck text-white text-xl"></i>
                            </div>
                            <div>
                                <p class="text-sm text-purple-600 font-medium">Livraison</p>
                                <p class="text-lg font-bold text-purple-900">
                                    ${commande.statut == 'LIVREE' ? 'Livrée' : 'En cours'}
                                </p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Informations de livraison -->
                <div class="bg-gray-50 rounded-xl p-6 mb-8">
                    <h2 class="text-xl font-bold text-gray-800 mb-4 flex items-center gap-2">
                        <i class="fas fa-map-marker-alt text-red-500"></i>
                        Adresse de livraison
                    </h2>
                    <div class="bg-white rounded-lg p-4 border-l-4 border-red-500">
                        <p class="text-gray-800 font-semibold text-lg">
                            <i class="fas fa-home mr-2 text-gray-400"></i>
                            ${commande.adresseLivraison}
                        </p>
                    </div>
                </div>

                <!-- Notes (si présentes) -->
                <c:if test="${not empty commande.notes}">
                    <div class="bg-yellow-50 rounded-xl p-6 mb-8 border-l-4 border-yellow-500">
                        <h2 class="text-xl font-bold text-gray-800 mb-3 flex items-center gap-2">
                            <i class="fas fa-sticky-note text-yellow-500"></i>
                            Notes
                        </h2>
                        <p class="text-gray-700 italic">${commande.notes}</p>
                    </div>
                </c:if>

                <!-- Liste des produits -->
                <div class="mb-8">
                    <h2 class="text-2xl font-bold text-gray-800 mb-6 flex items-center gap-2">
                        <i class="fas fa-box-open text-orange-500"></i>
                        Détails des articles
                    </h2>

                    <div class="space-y-4">
                        <c:forEach items="${commande.items}" var="item" varStatus="status">
                            <div class="bg-white border-2 border-gray-200 rounded-xl p-6 hover:shadow-lg transition-all duration-300 hover:border-orange-300">
                                <div class="flex items-center justify-between">
                                    <!-- Info produit -->
                                    <div class="flex items-center gap-6 flex-1">
                                        <div class="w-16 h-16 bg-gradient-to-br from-orange-100 to-red-100 rounded-lg flex items-center justify-center">
                                            <span class="text-2xl font-bold text-orange-600">${status.index + 1}</span>
                                        </div>
                                        
                                        <div class="flex-1">
                                            <h3 class="text-xl font-bold text-gray-800 mb-1">
                                                ${item.produit.nom}
                                            </h3>
                                            <div class="flex items-center gap-4 text-sm text-gray-600">
                                                <span class="flex items-center gap-1">
                                                    <i class="fas fa-tag text-orange-500"></i>
                                                    Prix unitaire: <fmt:formatNumber value="${item.prixUnitaire}" pattern="#,##0.00" /> FCFA
                                                </span>
                                                <span class="flex items-center gap-1">
                                                    <i class="fas fa-boxes text-blue-500"></i>
                                                    Quantité: <strong>${item.quantite}</strong>
                                                </span>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Sous-total -->
                                    <div class="text-right">
                                        <p class="text-sm text-gray-500 mb-1">Sous-total</p>
                                        <p class="text-2xl font-bold text-green-600">
                                            <fmt:formatNumber value="${item.sousTotal}" pattern="#,##0.00" /> FCFA
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>

                <!-- Récapitulatif du total -->
                <div class="bg-gradient-to-r from-gray-100 to-gray-200 rounded-xl p-8 mb-8">
                    <div class="flex justify-between items-center">
                        <h3 class="text-2xl font-bold text-gray-800">
                            <i class="fas fa-calculator mr-3 text-gray-600"></i>
                            Total de la commande
                        </h3>
                        <p class="text-4xl font-bold text-green-600">
                            <fmt:formatNumber value="${commande.montantTotal}" pattern="#,##0.00" /> FCFA
                        </p>
                    </div>
                </div>

                <!-- Actions -->
                <div class="flex gap-4">
                    <a href="?page=marketplace/commandes" 
                       class="flex-1 bg-gray-500 text-white py-4 px-6 rounded-xl hover:bg-gray-600 transition-colors text-center font-semibold text-lg">
                        <i class="fas fa-arrow-left mr-2"></i>
                        Retour
                    </a>

                    <c:if test="${commande.peutEtreAnnulee()}">
                        <form action="/marketplace/index?page=marketplace/commandes/annuler&commandeId=${commande.id}" method="post" class="flex-1">
                            <button type="submit" 
                                    class="w-full bg-red-500 text-white py-4 px-6 rounded-xl hover:bg-red-600 transition-colors font-semibold text-lg">
                                <i class="fas fa-times-circle mr-2"></i>
                                Annuler la commande
                            </button>
                        </form>
                    </c:if>

                    <c:if test="${commande.statut == 'LIVREE'}">
                        <button class="flex-1 bg-green-500 text-white py-4 px-6 rounded-xl hover:bg-green-600 transition-colors font-semibold text-lg">
                            <i class="fas fa-check-circle mr-2"></i>
                            Commande livrée
                        </button>
                    </c:if>
                </div>

                <!-- Timeline de statut (optionnel) -->
                <div class="mt-12 pt-8 border-t-2 border-gray-200">
                    <h3 class="text-xl font-bold text-gray-800 mb-6">
                        <i class="fas fa-timeline mr-2 text-blue-500"></i>
                        Historique de la commande
                    </h3>
                    <div class="flex items-center justify-between">
                        <div class="flex flex-col items-center">
                            <div class="w-12 h-12 rounded-full ${commande.statut != 'ANNULEE' ? 'bg-green-500' : 'bg-gray-300'} flex items-center justify-center mb-2">
                                <i class="fas fa-check text-white"></i>
                            </div>
                            <p class="text-sm font-semibold">Créée</p>
                        </div>
                        <div class="flex-1 h-1 ${commande.statut == 'CONFIRMEE' || commande.statut == 'EXPEDIEE' || commande.statut == 'LIVREE' ? 'bg-green-500' : 'bg-gray-300'}"></div>
                        <div class="flex flex-col items-center">
                            <div class="w-12 h-12 rounded-full ${commande.statut == 'CONFIRMEE' || commande.statut == 'EXPEDIEE' || commande.statut == 'LIVREE' ? 'bg-green-500' : 'bg-gray-300'} flex items-center justify-center mb-2">
                                <i class="fas fa-check text-white"></i>
                            </div>
                            <p class="text-sm font-semibold">Confirmée</p>
                        </div>
                        <div class="flex-1 h-1 ${commande.statut == 'EXPEDIEE' || commande.statut == 'LIVREE' ? 'bg-green-500' : 'bg-gray-300'}"></div>
                        <div class="flex flex-col items-center">
                            <div class="w-12 h-12 rounded-full ${commande.statut == 'EXPEDIEE' || commande.statut == 'LIVREE' ? 'bg-green-500' : 'bg-gray-300'} flex items-center justify-center mb-2">
                                <i class="fas fa-truck text-white"></i>
                            </div>
                            <p class="text-sm font-semibold">Expédiée</p>
                        </div>
                        <div class="flex-1 h-1 ${commande.statut == 'LIVREE' ? 'bg-green-500' : 'bg-gray-300'}"></div>
                        <div class="flex flex-col items-center">
                            <div class="w-12 h-12 rounded-full ${commande.statut == 'LIVREE' ? 'bg-green-500' : 'bg-gray-300'} flex items-center justify-center mb-2">
                                <i class="fas fa-home text-white"></i>
                            </div>
                            <p class="text-sm font-semibold">Livrée</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- Si la commande n'existe pas -->
    <c:if test="${empty commande}">
        <div class="bg-white rounded-2xl shadow-xl p-12 text-center">
            <i class="fas fa-exclamation-triangle text-8xl text-yellow-500 mb-6"></i>
            <h2 class="text-3xl font-bold text-gray-800 mb-4">Commande introuvable</h2>
            <p class="text-gray-600 mb-8">La commande que vous recherchez n'existe pas ou vous n'y avez pas accès.</p>
            <a href="?page=marketplace/commandes" class="inline-block bg-blue-500 text-white px-8 py-3 rounded-lg hover:bg-blue-600 transition-colors">
                <i class="fas fa-arrow-left mr-2"></i>
                Retour à mes commandes
            </a>
        </div>
    </c:if>
</div>