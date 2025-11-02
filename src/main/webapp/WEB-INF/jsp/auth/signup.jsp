<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Marketplace</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#1f2937',
                        secondary: '#374151',
                        accent: '#3b82f6',
                        success: '#10b981',
                        danger: '#ef4444'
                    }
                }
            }
        }
    </script>
</head>
<body class="min-h-screen flex bg-gray-50">
    <div class="flex flex-1">
        <!-- Illustration -->
        <div class="hidden lg:flex flex-1 bg-gradient-to-tr from-blue-400 to-purple-500 items-center justify-center text-white">
            <div class="text-center space-y-4">
                <h1 class="text-4xl font-bold">Rejoignez Marketplace</h1>
                <p class="text-lg">Vendez et achetez vos produits facilement.</p>
                <i class="fas fa-box-open text-6xl mt-6 animate-bounce"></i>
            </div>
        </div>

        <!-- Formulaire -->
        <div class="flex flex-1 items-center justify-center">
            <div class="w-full max-w-md bg-white shadow-2xl rounded-xl p-10 space-y-6">
                <h2 class="text-3xl font-bold text-primary text-center">Créer un compte</h2>

                <c:if test="${not empty error}">
                    <div class="bg-danger/20 text-danger px-4 py-2 rounded text-center">${error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/signup" method="post" class="space-y-4">
                    <div>
                        <label for="nom" class="block text-sm font-medium text-gray-700">Nom</label>
                        <input type="text" name="nom" id="nom" required
                               class="w-full px-4 py-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-accent focus:border-accent">
                    </div>
                    <div>
                        <label for="prenom" class="block text-sm font-medium text-gray-700">Prénom</label>
                        <input type="text" name="prenom" id="prenom" required
                               class="w-full px-4 py-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-accent focus:border-accent">
                    </div>
                    <div>
                        <label for="email" class="block text-sm font-medium text-gray-700">Email</label>
                        <input type="email" name="email" id="email" required
                               class="w-full px-4 py-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-accent focus:border-accent">
                    </div>
                    <div>
                        <label for="password" class="block text-sm font-medium text-gray-700">Mot de passe</label>
                        <input type="password" name="password" id="password" required
                               class="w-full px-4 py-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-accent focus:border-accent">
                    </div>
                    <div>
                        <label for="role" class="block text-sm font-medium text-gray-700">Rôle</label>
                        <select name="role" id="role" required
                                class="w-full px-4 py-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-accent focus:border-accent">
                            <option value="" disabled selected>Choisir un rôle</option>
                            <option value="VENDEUR">Vendeur</option>
                            <option value="ACHETEUR">Acheteur</option>
                        </select>
                    </div>
                    <button type="submit"
                            class="w-full py-3 bg-accent text-white font-bold rounded-lg hover:bg-blue-500 transition">S'inscrire
                    </button>
                </form>

                <p class="text-center text-gray-500">
                    Déjà un compte?
                    <a href="${pageContext.request.contextPath}/login" class="text-accent font-semibold hover:underline">Se connecter</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>
