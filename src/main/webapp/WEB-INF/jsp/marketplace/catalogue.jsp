<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="bg-gray-100 h-[500px] p-2">

    <!-- Barre de recherche -->
    <div class="mb-6 flex justify-center">
        <form action="" method="get" class="flex gap-2">
            <input type="hidden" name="page" value="marketplace/catalogue" />
            <input type="text" 
                name="q" 
                placeholder="Rechercher un produit..."
                value="${param.q}" 
                class="px-4 py-2 rounded-md border w-[600px] focus:outline-none focus:ring-2 focus:ring-blue-500">
            <button type="submit" 
                class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition">
                Rechercher
            </button>
        </form>
    </div>



    <!-- Message d'erreur si aucun produit -->
    <c:if test="${empty produits}">
        <div class="text-center text-red-600 font-semibold mb-4">
            Aucun produit trouvé.
        </div>
    </c:if>

    <!-- Liste des produits en grille -->
    <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6 overflow-y-auto h-[480px]">
        <c:forEach var="produit" items="${produits}">
            <div class="bg-white rounded-xl shadow-lg p-4 flex flex-col hover:shadow-xl transition">
                <img src="${produit.imageUrl != null ? produit.imageUrl : '/images/default-product.png'}" 
                    alt="${produit.nom}" 
                    class="h-40 w-full object-cover rounded-md mb-3">
                
                <h3 class="text-lg font-semibold mb-1 text-gray-800">${produit.nom}</h3>
                <p class="text-gray-600 text-sm mb-3">${produit.description}</p>
                
                <div class="mt-auto">
                    <p class="text-blue-600 font-bold mb-2">
                        <fmt:formatNumber value="${produit.prixVente}" type="currency" currencySymbol=" FCFA"/>
                    </p>
                    <div class="flex justify-between gap-2 ">
                        <form action="/marketplace/index?page=marketplace/panier/ajouter" method="post" class="inline">
                            <input type="hidden" name="produitId" value="${produit.id}">
                            <button type="submit" 
                                class="px-4 py-2 bg-yellow-500 text-white rounded-md hover:bg-yellow-600 transition">
                                + Panier
                            </button>
                        </form>
                        
                        
                        <a href="/marketplace/index?page=details&produitId=${produit.id}" 
                            class="px-4 py-2 bg-blue-500 text-white rounded-md hover:bg-blue-600 transition">
                            Voir détails
                        </a>
                    </div>
                </div>
            </div>
            
        </c:forEach>
    </div>
</div>




















