<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="max-w-6xl mx-auto">
    <!-- En-tête -->
    <div class="mb-6">
        <h1 class="text-3xl font-bold text-gray-600 mb-2">Mon Panier</h1>
        <p class="text-gray-600">
            <c:choose>
                <c:when test="${empty items}">
                    Votre panier est vide
                </c:when>
                <c:otherwise>
                    ${items.size()} article(s) dans votre panier
                </c:otherwise>
            </c:choose>
        </p>
    </div>
    <div class="overflow-y-auto h-[450px]">
        <!-- Messages Flash -->
        <c:if test="${not empty success}">
            <div class="mb-4 p-4 bg-green-100 border border-green-400 text-green-700 rounded-lg flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <i class="fas fa-check-circle text-xl"></i>
                    <span class="font-medium">${success}</span>
                </div>
                <button onclick="this.parentElement.parentElement.remove()" class="text-green-700 hover:text-green-900">
                    <i class="fas fa-times"></i>
                </button>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="mb-4 p-4 bg-red-100 border border-red-400 text-red-700 rounded-lg flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <i class="fas fa-exclamation-circle text-xl"></i>
                    <span class="font-medium">${error}</span>
                </div>
                <button onclick="this.parentElement.parentElement.remove()" class="text-red-700 hover:text-red-900">
                    <i class="fas fa-times"></i>
                </button>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${empty items}">
                <!-- Panier vide -->
                <div class="text-center py-16 bg-white rounded-2xl shadow-lg">
                    <div class="w-32 h-32 mx-auto mb-6 bg-gradient-to-br from-blue-100 to-purple-100 rounded-full flex items-center justify-center">
                        <i class="fas fa-shopping-cart text-6xl text-blue-400"></i>
                    </div>
                    <h2 class="text-2xl font-bold text-gray-900 mb-2">Votre panier est vide</h2>
                    <p class="text-gray-600 mb-6">Découvrez nos produits et ajoutez-les à votre panier</p>
                    <a href="/marketplace/index?page=marketplace/catalogue" class="inline-flex items-center gap-2 px-6 py-3 bg-gradient-to-r from-blue-600 to-purple-600 text-white rounded-lg hover:from-blue-700 hover:to-purple-700 transition-all transform hover:scale-105 shadow-lg">
                        <i class="fas fa-shopping-bag"></i>
                        Découvrir le catalogue
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <!-- Contenu du panier -->
                <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                    <!-- Liste des produits -->
                    <div class="lg:col-span-2 space-y-4">
                        <c:forEach items="${items}" var="item">
                            <div class="bg-white rounded-xl shadow-md hover:shadow-xl transition-shadow overflow-hidden">
                                <div class="p-6">
                                    <div class="flex gap-6">
                                        <!-- Image du produit -->
                                        <div class="flex-shrink-0">
                                            <c:choose>
                                                <c:when test="${not empty item.produit.imageUrl}">
                                                    <img src="${item.produit.imageUrl}" 
                                                        alt="${item.produit.nom}" 
                                                        class="w-32 h-32 object-cover rounded-lg">
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="w-32 h-32 bg-gradient-to-br from-blue-100 to-purple-100 rounded-lg flex items-center justify-center">
                                                        <i class="fas fa-image text-4xl text-gray-400"></i>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <!-- Détails du produit -->
                                        <div class="flex-1 min-w-0">
                                            <div class="flex justify-between items-start mb-2">
                                                <div class="flex-1 pr-4">
                                                    <h3 class="text-lg font-semibold text-blue-600 transition-colors">
                                                        <h2>
                                                            ${item.produit.nom}
                                                        </h2>
                                                    </h3>
                                                    <p class="text-sm text-gray-600 line-clamp-2">
                                                        ${item.produit.description}
                                                    </p>
                                                </div>
                                                <!-- Bouton supprimer -->
                                                <form action="/marketplace/index" method="get">
                                                    <input type="hidden" name="page" value="marketplace/panier/supprimer">
                                                    <input type="hidden" name="produitId" value="${item.produit.id}">
                                                    <button type="submit" class="text-red-600 hover:text-red-800 hover:bg-red-50 p-2 rounded-lg transition-colors">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </form>
                                                
                                            </div>

                                            <!-- Prix et quantité -->
                                            <div class="flex items-center justify-between mt-4">
                                                <!-- Contrôle de quantité -->
                                                <form action="/marketplace/index" method="post" class="flex items-center gap-3">
                                                    <input type="hidden" name="page" value="marketplace/panier/modifier">
                                                    <input type="hidden" name="produitId" value="${item.produit.id}">
                                                    
                                                    <label class="text-sm text-gray-600 font-medium">Quantité:</label>
                                                    <div class="flex items-center border-2 border-gray-300 rounded-lg hover:border-blue-400 transition-colors">
                                                        <button type="button" onclick="decrementQuantity(this)" class="px-3 py-2 hover:bg-gray-100 transition-colors">
                                                            <i class="fas fa-minus text-sm"></i>
                                                        </button>
                                                        <input type="number" name="quantite" value="${item.quantite}" min="1" max="99"
                                                            class="w-16 text-center border-x-2 border-gray-300 py-2 focus:outline-none font-semibold"
                                                            onchange="this.form.submit()">
                                                        <button type="button" onclick="incrementQuantity(this)" class="px-3 py-2 hover:bg-gray-100 transition-colors">
                                                            <i class="fas fa-plus text-sm"></i>
                                                        </button>
                                                    </div>
                                                </form>
                                                

                                                <!-- Prix -->
                                                <div class="text-right">
                                                    <p class="text-sm text-gray-600">
                                                        <fmt:formatNumber value="${item.produit.prixVente}" type="number" minFractionDigits="2" maxFractionDigits="2"/>FCFA × ${item.quantite}
                                                    </p>
                                                    <p class="text-xl font-bold text-blue-600">
                                                        <fmt:formatNumber value="${item.sousTotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/>FCFA
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>

                        <!-- Bouton vider le panier -->
                        <form action="/marketplace/index?page=marketplace/panier/vider" method="post">
                            <button type="submit" 
                                    class="w-full py-3 border-2 border-red-600 text-red-600 rounded-lg hover:bg-red-50 transition-colors font-medium flex items-center justify-center gap-2"
                            >                                
                                <i class="fas fa-trash-alt"></i>
                                Vider le panier
                            </button>
                        </form>
                    </div>

                    <!-- Résumé de la commande -->
                    <div class="lg:col-span-1">
                        <div class="bg-white rounded-xl shadow-lg p-6 sticky top-6">
                            <h2 class="text-xl font-bold text-gray-900 mb-6 flex items-center gap-2">
                                <i class="fas fa-receipt text-blue-600"></i>
                                Résumé
                            </h2>
                            
                            <!-- Détails du prix -->
                            <div class="space-y-3 mb-6">
                                <div class="flex justify-between text-gray-600">
                                    <span>Sous-total</span>
                                    <span class="font-medium">
                                        <fmt:formatNumber value="${total}" type="number" minFractionDigits="2" maxFractionDigits="2"/>FCFA
                                    </span>
                                </div>
                                <div class="flex justify-between text-gray-600">
                                    <span>Livraison</span>
                                    <span class="text-green-600 font-medium flex items-center gap-1">
                                        <i class="fas fa-check-circle text-sm"></i>
                                        Gratuite
                                    </span>
                                </div>
                                <div class="flex justify-between text-gray-600">
                                    <span>TVA (20%)</span>
                                    <span class="font-medium">
                                        <fmt:formatNumber value="${total * 0.20}" type="number" minFractionDigits="2" maxFractionDigits="2"/>FCFA
                                    </span>
                                </div>
                                <div class="border-t pt-3 flex justify-between text-lg font-bold text-gray-900">
                                    <span>Total TTC</span>
                                    <span class="text-blue-600">
                                        <fmt:formatNumber value="${total * 1.20}" type="number" minFractionDigits="2" maxFractionDigits="2"/>FCFA
                                    </span>
                                </div>
                            </div>

                            <!-- Code promo (optionnel) -->
                            <div class="mb-6 pb-6 border-b">
                                <button onclick="togglePromo()" class="text-blue-600 hover:text-blue-800 text-sm font-medium flex items-center gap-2">
                                    <i class="fas fa-tag"></i>
                                    Ajouter un code promo
                                </button>
                                <div id="promoForm" class="hidden mt-3">
                                    <div class="flex gap-2">
                                        <input type="text" 
                                            placeholder="Code promo" 
                                            class="flex-1 px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm">
                                        <button class="px-4 py-2 bg-gray-800 text-white rounded-lg hover:bg-gray-900 transition-colors text-sm font-medium">
                                            Appliquer
                                        </button>
                                    </div>
                                </div>
                            </div>

                            <!-- Boutons d'action -->
                            <div class="space-y-3">
                                <button onclick="showCheckoutModal()" 
                                        class="w-full py-4 bg-gradient-to-r from-blue-600 to-purple-600 text-white rounded-lg hover:from-blue-700 hover:to-purple-700 transition-all transform hover:scale-105 font-semibold shadow-lg flex items-center justify-center gap-2">
                                    <i class="fas fa-check-circle"></i>
                                    Passer la commande
                                </button>

                                <a href="/marketplace/" 
                                class="block w-full py-3 text-center border-2 border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium">
                                    <i class="fas fa-arrow-left mr-2"></i>
                                    Continuer les achats
                                </a>
                            </div>

                            <!-- Garanties -->
                            <div class="mt-6 pt-6 border-t space-y-3">
                                <div class="flex items-center gap-3 text-sm text-gray-600">
                                    <div class="w-8 h-8 bg-green-100 rounded-full flex items-center justify-center flex-shrink-0">
                                        <i class="fas fa-shield-alt text-green-600"></i>
                                    </div>
                                    <span>Paiement 100% sécurisé</span>
                                </div>
                                <div class="flex items-center gap-3 text-sm text-gray-600">
                                    <div class="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center flex-shrink-0">
                                        <i class="fas fa-truck text-blue-600"></i>
                                    </div>
                                    <span>Livraison rapide gratuite</span>
                                </div>
                                <div class="flex items-center gap-3 text-sm text-gray-600">
                                    <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center flex-shrink-0">
                                        <i class="fas fa-undo text-purple-600"></i>
                                    </div>
                                    <span>Retour sous 30 jours</span>
                                </div>
                            </div>

                            <!-- Méthodes de paiement acceptées -->
                            <div class="mt-6 pt-6 border-t">
                                <p class="text-xs text-gray-500 mb-2">Méthodes de paiement acceptées</p>
                                <div class="flex gap-2 flex-wrap">
                                    <div class="w-12 h-8 bg-gray-100 rounded flex items-center justify-center">
                                        <i class="fab fa-cc-visa text-blue-600 text-xl"></i>
                                    </div>
                                    <div class="w-12 h-8 bg-gray-100 rounded flex items-center justify-center">
                                        <i class="fab fa-cc-mastercard text-red-600 text-xl"></i>
                                    </div>
                                    <div class="w-12 h-8 bg-gray-100 rounded flex items-center justify-center">
                                        <i class="fab fa-cc-paypal text-blue-500 text-xl"></i>
                                    </div>
                                    <div class="w-12 h-8 bg-gray-100 rounded flex items-center justify-center">
                                        <i class="fab fa-cc-amex text-blue-400 text-xl"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    </div>

    

<!-- Modal de confirmation de commande -->
<div id="checkoutModal" class="hidden fixed inset-0 bg-black bg-opacity-50 z-50 flex items-center justify-center p-4">
    <div class="bg-white rounded-2xl max-w-md w-full p-6 shadow-2xl animate-fade-in">
        <div class="flex items-center justify-between mb-4">
            <h2 class="text-2xl font-bold text-gray-900">Confirmer la commande</h2>
            <button onclick="hideCheckoutModal()" class="text-gray-400 hover:text-gray-600">
                <i class="fas fa-times text-xl"></i>
            </button>
        </div>
        
        <form action="/marketplace/index?page=marketplace/commande/passer" method="post">
            <div class="mb-4">
                <label class="block text-sm font-medium text-gray-700 mb-2">
                    <i class="fas fa-map-marker-alt text-blue-600 mr-1"></i>
                    Adresse de livraison *
                </label>
                <textarea name="adresseLivraison" 
                    required
                    rows="3"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    placeholder="Numéro, rue, code postal, ville"></textarea>
            </div>

            <div class="mb-6">
                <label class="block text-sm font-medium text-gray-700 mb-2">
                    <i class="fas fa-comment-alt text-gray-600 mr-1"></i>
                    Notes de livraison (optionnel)
                </label>
                <textarea name="notes" 
                        rows="2"
                        class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                        placeholder="Instructions spéciales, code d'accès, etc."></textarea>
            </div>

            <!-- Résumé rapide -->
            <div class="mb-6 p-4 bg-gray-50 rounded-lg">
                <div class="flex justify-between text-sm mb-2">
                    <span class="text-gray-600">Articles</span>
                    <span class="font-medium">${items.size()}</span>
                </div>
                <div class="flex justify-between font-bold text-lg">
                    <span>Total</span>
                    <span class="text-blue-600">
                        <fmt:formatNumber value="${total * 1.20}" type="number" minFractionDigits="2" maxFractionDigits="2"/>FCFA
                    </span>
                </div>
            </div>

            <div class="flex gap-3">
                <button type="button" 
                        onclick="hideCheckoutModal()"
                        class="flex-1 py-3 border-2 border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium">
                    Annuler
                </button>
                <button type="submit" 
                        class="flex-1 py-3 bg-gradient-to-r from-blue-600 to-purple-600 text-white rounded-lg hover:from-blue-700 hover:to-purple-700 transition-all font-semibold shadow-lg">
                    <i class="fas fa-check mr-2"></i>
                    Confirmer
                </button>
            </div>
        </form>
    </div>
</div>

<style>
    .line-clamp-2 {
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: scale(0.95);
        }
        to {
            opacity: 1;
            transform: scale(1);
        }
    }
    
    .animate-fade-in {
        animation: fadeIn 0.3s ease-out;
    }
</style>

<script>
    function incrementQuantity(btn) {
        const input = btn.parentElement.querySelector('input[type="number"]');
        if (parseInt(input.value) < 99) {
            input.value = parseInt(input.value) + 1;
            input.form.submit();
        }
    }

    function decrementQuantity(btn) {
        const input = btn.parentElement.querySelector('input[type="number"]');
        if (parseInt(input.value) > 1) {
            input.value = parseInt(input.value) - 1;
            input.form.submit();
        }
    }

    function showCheckoutModal() {
        document.getElementById('checkoutModal').classList.remove('hidden');
        document.body.style.overflow = 'hidden'; // Empêcher le scroll
    }

    function hideCheckoutModal() {
        document.getElementById('checkoutModal').classList.add('hidden');
        document.body.style.overflow = ''; // Réactiver le scroll
    }

    function togglePromo() {
        const form = document.getElementById('promoForm');
        form.classList.toggle('hidden');
    }

    // Fermer le modal en cliquant à l'extérieur
    document.getElementById('checkoutModal')?.addEventListener('click', function(e) {
        if (e.target === this) {
            hideCheckoutModal();
        }
    });

    
    setTimeout(() => {
        const alerts = document.querySelectorAll('[class*="bg-green-100"], [class*="bg-red-100"]');
        alerts.forEach(alert => {
            alert.style.transition = 'opacity 0.5s';
            alert.style.opacity = '0';
            setTimeout(() => alert.remove(), 500);
        });
    }, 5000);
</script>