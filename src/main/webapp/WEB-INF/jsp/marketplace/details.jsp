<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="bg-gray-100 h-[500px]  p-6 flex justify-center items-center flex-col">

    <div class="flex start w-full">
        <button type="button" onclick="history.back()" 
            class="px-4 py-2 bg-gray-600 text-white rounded-md hover:bg-gray-700 transition">
            ← Retour
        </button>
    </div>

    <c:if test="${produit != null}">
        <div class="bg-white rounded-lg shadow-lg max-w-4xl w-full flex flex-col md:flex-row gap-6 p-6">
            <!-- Image du produit -->
            <div class="md:w-1/2 flex items-center justify-center">
                <img src="${produit.imageUrl != null ? produit.imageUrl : '/images/default-product.png'}" 
                    alt="${produit.nom}" class="rounded-lg object-cover w-full h-64 md:h-80">
            </div>

            <!-- Informations du produit -->
            <div class="md:w-1/2 flex flex-col justify-between">
                <div>
                    <h1 class="text-3xl font-bold mb-2">${produit.nom}</h1>
                    <h3 class="text-2xl text-yellow-400 font-bold mb-2"> Categorie : ${produit.categorie}</h3>
                    <p class="text-gray-700 mb-4">${produit.description}</p>
                    <p class="text-lg font-semibold mb-2 text-blue-600">
                        <fmt:formatNumber value="${produit.prixVente}" type="currency" currencySymbol="FCFA"/>
                    </p>
                    <p class="text-gray-600 mb-2">
                        Quantité disponible : <span class="font-medium">${produit.quantite}</span>
                    </p>
                    <c:if test="${produit.quantite < produit.seuilAlerte}">
                        <p class="text-red-600 font-semibold mb-2">Produit en alerte : faible stock !</p>
                    </c:if>
                </div>

                <!-- Bouton Ajouter au panier -->
                <div class="mt-4">
                    <form action="/marketplace/index?page=marketplace/panier/ajouter" method="post" class="flex gap-2">
                        <input type="hidden" name="produitId" value="${produit.id}" />
                        <input type="number" name="quantite" value="1" min="1" max="${produit.quantite}" 
                            class="w-20 px-2 py-1 border rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                        <button type="submit" 
                                class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition">
                            Ajouter au panier
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </c:if>

    <c:if test="${produit == null}">
        <div class="text-center text-red-600 font-semibold">
            Produit introuvable.
        </div>
    </c:if>
</div>
