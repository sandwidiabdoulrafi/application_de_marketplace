<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="max-w-7xl mx-auto">
    <!-- Messages de notification -->
    <c:if test="${not empty success}">
        <div class="bg-green-100 border-l-4 border-green-500 text-green-700 p-4 mb-6 rounded-lg animate-fade-in">
            <i class="fas fa-check-circle mr-2"></i>${success}
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-6 rounded-lg">
            <i class="fas fa-exclamation-circle mr-2"></i>${error}
        </div>
    </c:if>

    <!-- Vérification de la session -->
    <c:choose>
        <c:when test="${not empty sessionScope.utilisateurConnecte}">
            <c:set var="user" value="${sessionScope.utilisateurConnecte}" />
            
            <!-- En-tête du profil -->
            <div class="bg-gradient-to-r from-purple-500 to-pink-600 rounded-2xl shadow-2xl p-8 mb-8 text-white">
                <div class="flex items-center gap-6">
                    <!-- Avatar -->
                    <div class="w-32 h-32 rounded-full bg-white/20 backdrop-blur-sm flex items-center justify-center text-white text-5xl font-bold shadow-2xl border-4 border-white/30">
                        ${user.nom.substring(0,1).toUpperCase()}${user.prenom.substring(0,1).toUpperCase()}
                    </div>
                    
                    <!-- Informations principales -->
                    <div class="flex-1">
                        <h1 class="text-4xl font-bold mb-2">
                            ${user.prenom} ${user.nom}
                        </h1>
                        <p class="text-purple-100 text-lg mb-3">
                            <i class="fas fa-envelope mr-2"></i>${user.email}
                        </p>
                        <span class="inline-block px-4 py-2 bg-white/20 backdrop-blur-sm rounded-full text-sm font-semibold">
                            <i class="fas fa-user-tag mr-2"></i>${user.role}
                        </span>
                    </div>
                </div>
            </div>

            <!-- Formulaire de modification du profil -->
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                <!-- Informations personnelles -->
                <div class="lg:col-span-2">
                    <div class="bg-white rounded-2xl shadow-xl p-8">
                        <h2 class="text-2xl font-bold text-gray-800 mb-6 flex items-center gap-2">
                            <i class="fas fa-user-edit text-blue-500"></i>
                            Informations personnelles
                        </h2>

                        <form action="/marketplace/index" method="post" class="space-y-6">
                            <input type="hidden" name="page" value="profil/update">
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <!-- Nom -->
                                <div>
                                    <label class="block text-gray-700 font-semibold mb-2">
                                        <i class="fas fa-user mr-2 text-gray-400"></i>Nom
                                    </label>
                                    <input type="text" name="nom" value="${user.nom}" 
                                        class="w-full px-4 py-3 border-2 border-gray-300 rounded-lg focus:outline-none focus:border-blue-500 transition-colors"
                                        required>
                                </div>

                                <!-- Prénom -->
                                <div>
                                    <label class="block text-gray-700 font-semibold mb-2">
                                        <i class="fas fa-user mr-2 text-gray-400"></i>Prénom
                                    </label>
                                    <input type="text" name="prenom" value="${user.prenom}" 
                                        class="w-full px-4 py-3 border-2 border-gray-300 rounded-lg focus:outline-none focus:border-blue-500 transition-colors"
                                        required>
                                </div>
                            </div>

                            <!-- Email -->
                            <div>
                                <label class="block text-gray-700 font-semibold mb-2">
                                    <i class="fas fa-envelope mr-2 text-gray-400"></i>Email
                                </label>
                                <input type="email" name="email" value="${user.email}" 
                                    class="w-full px-4 py-3 border-2 border-gray-300 rounded-lg focus:outline-none focus:border-blue-500 transition-colors"
                                    required>
                            </div>

                            <!-- Rôle (lecture seule) -->
                            <div>
                                <label class="block text-gray-700 font-semibold mb-2">
                                    <i class="fas fa-user-tag mr-2 text-gray-400"></i>Rôle
                                </label>
                                <input type="text" value="${user.role}" 
                                    class="w-full px-4 py-3 border-2 border-gray-200 rounded-lg bg-gray-50 text-gray-600"
                                    disabled>
                            </div>

                            <!-- Boutons -->
                            <div class="flex gap-4 pt-4">
                                <button type="submit" 
                                    class="flex-1 bg-gradient-to-r from-blue-500 to-blue-600 text-white py-3 px-6 rounded-lg hover:from-blue-600 hover:to-blue-700 transition-all font-semibold shadow-lg hover:shadow-xl">
                                    <i class="fas fa-save mr-2"></i>
                                    Enregistrer les modifications
                                </button>
                                <button type="reset" 
                                    class="px-6 py-3 border-2 border-gray-300 text-gray-700 rounded-lg hover:bg-gray-100 transition-colors font-semibold">
                                    <i class="fas fa-undo mr-2"></i>
                                    Annuler
                                </button>
                            </div>
                        </form>
                    </div>

                    <!-- Changement de mot de passe -->
                    <div class="bg-white rounded-2xl shadow-xl p-8 mt-8">
                        <h2 class="text-2xl font-bold text-gray-800 mb-6 flex items-center gap-2">
                            <i class="fas fa-lock text-yellow-500"></i>
                            Sécurité
                        </h2>

                        <c:if test="${not empty error}">
                            <p class="text-red-500 mt-2">${error}</p>
                        </c:if>
                        <c:if test="${not empty success}">
                            <p class="text-green-500 mt-2">${success}</p>
                        </c:if>

                        <form action="/marketplace/index" method="post" class="space-y-6">
                            <input type="hidden" name="page" value="profil/change-password">

                            <!-- Ancien mot de passe -->
                            <div>
                                <label class="block text-gray-700 font-semibold mb-2">
                                    <i class="fas fa-key mr-2 text-gray-400"></i>Mot de passe actuel
                                </label>
                                <input type="password" name="oldPassword" 
                                    class="w-full px-4 py-3 border-2 border-gray-300 rounded-lg focus:outline-none focus:border-yellow-500 transition-colors"
                                    placeholder="Entrez votre mot de passe actuel"
                                    required>
                            </div>

                            <!-- Nouveau mot de passe -->
                            <div>
                                <label class="block text-gray-700 font-semibold mb-2">
                                    <i class="fas fa-lock mr-2 text-gray-400"></i>Nouveau mot de passe
                                </label>
                                <input type="password" name="newPassword" 
                                    class="w-full px-4 py-3 border-2 border-gray-300 rounded-lg focus:outline-none focus:border-yellow-500 transition-colors"
                                    placeholder="Entrez un nouveau mot de passe"
                                    required>
                            </div>

                            <!-- Confirmation -->
                            <div>
                                <label class="block text-gray-700 font-semibold mb-2">
                                    <i class="fas fa-lock mr-2 text-gray-400"></i>Confirmer le mot de passe
                                </label>
                                <input type="password" name="confirmPassword" 
                                    class="w-full px-4 py-3 border-2 border-gray-300 rounded-lg focus:outline-none focus:border-yellow-500 transition-colors"
                                    placeholder="Confirmez le nouveau mot de passe"
                                    required>
                            </div>

                            <button type="submit" 
                                class="w-full bg-gradient-to-r from-yellow-500 to-orange-500 text-white py-3 px-6 rounded-lg hover:from-yellow-600 hover:to-orange-600 transition-all font-semibold shadow-lg hover:shadow-xl">
                                <i class="fas fa-shield-alt mr-2"></i>
                                Changer le mot de passe
                            </button>
                        </form>
                    </div>
                </div>

                <!-- Sidebar -->
                <div class="space-y-6">
                    <!-- Carte avatar -->
                    <div class="bg-gradient-to-br from-purple-500 to-pink-500 rounded-2xl shadow-xl p-8 text-white text-center">
                        <div class="w-32 h-32 mx-auto rounded-full bg-white/20 backdrop-blur-sm flex items-center justify-center text-6xl font-bold mb-4 border-4 border-white/30">
                            ${user.nom.substring(0,1).toUpperCase()}${user.prenom.substring(0,1).toUpperCase()}
                        </div>
                        <h3 class="text-xl font-bold mb-2">${user.prenom} ${user.nom}</h3>
                        <p class="text-purple-100 mb-4">${user.email}</p>
                    </div>

                    <!-- Actions rapides -->
                    <div class="bg-white rounded-2xl shadow-xl p-6">
                        <h3 class="text-xl font-bold text-gray-800 mb-4">Actions rapides</h3>
                        <div class="space-y-3">
                            <a href="?page=marketplace/commandes" 
                               class="block w-full bg-blue-50 hover:bg-blue-100 text-blue-700 py-3 px-4 rounded-lg transition-colors text-center font-semibold">
                                <i class="fas fa-box mr-2"></i>Mes commandes
                            </a>
                            <a href="?page=marketplace/panier" 
                               class="block w-full bg-green-50 hover:bg-green-100 text-green-700 py-3 px-4 rounded-lg transition-colors text-center font-semibold">
                                <i class="fas fa-shopping-cart mr-2"></i>Mon panier
                            </a>
                            <a href="?page=marketplace/catalogue" 
                               class="block w-full bg-purple-50 hover:bg-purple-100 text-purple-700 py-3 px-4 rounded-lg transition-colors text-center font-semibold">
                                <i class="fas fa-store mr-2"></i>Catalogue
                            </a>
                            <a href="/logout" 
                               class="block w-full bg-red-50 hover:bg-red-100 text-red-700 py-3 px-4 rounded-lg transition-colors text-center font-semibold">
                                <i class="fas fa-sign-out-alt mr-2"></i>Déconnexion
                            </a>
                        </div>
                    </div>
                </div>
            </div>

        </c:when>
        <c:otherwise>
            <!-- Utilisateur non connecté -->
            <div class="bg-white rounded-2xl shadow-xl p-12 text-center">
                <i class="fas fa-user-slash text-8xl text-red-500 mb-6"></i>
                <h2 class="text-3xl font-bold text-gray-800 mb-4">Accès non autorisé</h2>
                <p class="text-gray-600 mb-8">Vous devez être connecté pour accéder à votre profil.</p>
                <a href="/login" class="inline-block bg-blue-500 text-white px-8 py-3 rounded-lg hover:bg-blue-600 transition-colors font-semibold">
                    <i class="fas fa-sign-in-alt mr-2"></i>
                    Se connecter
                </a>
            </div>
        </c:otherwise>
    </c:choose>
</div>