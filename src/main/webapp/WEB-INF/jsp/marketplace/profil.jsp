<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="bg-gray-100 min-h-screen p-6 flex justify-center">
    <div class="bg-white rounded-lg shadow-lg max-w-3xl w-full p-6">
        <h1 class="text-2xl font-bold mb-6">Mon profil</h1>

        <c:if test="${utilisateur != null}">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <!-- Informations personnelles -->
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-700 font-medium mb-1">Nom</label>
                        <input type="text" value="${utilisateur.nom}" 
                            class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" disabled>
                    </div>
                    <div>
                        <label class="block text-gray-700 font-medium mb-1">Prénom</label>
                        <input type="text" value="${utilisateur.prenom}" 
                            class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" disabled>
                    </div>
                    <div>
                        <label class="block text-gray-700 font-medium mb-1">Email</label>
                        <input type="email" value="${utilisateur.email}" 
                            class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    <div>
                        <label class="block text-gray-700 font-medium mb-1">Rôle</label>
                        <input type="text" value="${utilisateur.role}" 
                            class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" disabled>
                    </div>
                    <div>
                        <label class="block text-gray-700 font-medium mb-1">Mot de passe</label>
                        <input type="password" value="" placeholder="Nouveau mot de passe" 
                            class="w-full px-4 py-2 border rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                </div>

                <!-- Avatar ou informations supplémentaires -->
                <div class="flex flex-col items-center justify-center space-y-4">
                    <div class="w-32 h-32 rounded-full bg-gradient-to-r from-blue-400 to-purple-500 flex items-center justify-center text-white text-4xl font-bold">
                        ${utilisateur.nom.substring(0,1)}${utilisateur.prenom.substring(0,1)}
                    </div>
                    <button class="px-6 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition">
                        Mettre à jour le profil
                    </button>
                </div>
            </div>
        </c:if>

        <c:if test="${utilisateur == null}">
            <div class="text-center text-red-600 font-semibold">
                Aucun utilisateur connecté.
            </div>
        </c:if>
    </div>
</div>
