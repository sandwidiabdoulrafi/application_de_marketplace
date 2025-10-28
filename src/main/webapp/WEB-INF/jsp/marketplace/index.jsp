<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Marketplace Dashboard</title>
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
                        warning: '#f59e0b',
                        danger: '#ef4444'
                    }
                }
            }
        }
    </script>
    <style>
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        @keyframes slideIn {
            from { transform: translateX(-100%); }
            to { transform: translateX(0); }
        }
        
        @keyframes shimmer {
            0% { background-position: -1000px 0; }
            100% { background-position: 1000px 0; }
        }
        
        .nav-item {
            position: relative;
            overflow: hidden;
        }
        
        .nav-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent);
            transition: left 0.5s;
        }
        
        .nav-item:hover::before {
            left: 100%;
        }
        
        .nav-item.active {
            background: linear-gradient(90deg, rgba(59, 130, 246, 0.2), rgba(147, 51, 234, 0.2));
            border-left: 3px solid #3b82f6;
        }
        
        .glass-effect {
            backdrop-filter: blur(10px);
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .loading-shimmer {
            background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
            background-size: 1000px 100%;
            animation: shimmer 2s infinite;
        }
        
        /* Mobile responsiveness */
        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease-in-out;
                position: fixed;
                z-index: 50;
                height: 100vh;
            }
            
            .sidebar.open {
                transform: translateX(0);
            }
            
            .overlay {
                display: none;
                position: fixed;
                inset: 0;
                background: rgba(0, 0, 0, 0.5);
                z-index: 40;
            }
            
            .overlay.show {
                display: block;
            }
        }
    </style>
</head>
<body class="bg-gradient-to-br from-gray-50 to-gray-100 min-h-screen">
    <div class="h-screen w-screen flex flex-col">
        <!-- Header amélioré -->
        <header class="glass-effect backdrop-blur-md bg-gradient-to-r from-primary to-secondary text-white shadow-2xl relative overflow-hidden z-30">
            <div class="absolute inset-0 bg-gradient-to-r from-blue-600/20 to-purple-600/20"></div>
            <div class="relative flex items-center justify-between p-4 z-10">
                <!-- Logo et menu burger mobile -->
                <div class="flex items-center gap-4">
                    <!-- Bouton menu mobile -->
                    <button onclick="toggleSidebar()" class="md:hidden w-10 h-10 flex items-center justify-center hover:bg-white/10 rounded-lg transition-colors">
                        <i class="fas fa-bars text-xl"></i>
                    </button>
                    
                    <div class="flex items-center gap-3 animate-slide-in">
                        <div class="w-10 h-10 bg-gradient-to-r from-blue-400 to-purple-500 rounded-lg flex items-center justify-center shadow-lg">
                            <i class="fas fa-store text-white text-lg"></i>
                        </div>
                        <h1 class="text-xl md:text-2xl font-bold bg-gradient-to-r from-white to-gray-200 bg-clip-text text-transparent">
                            Marketplace Pro
                        </h1>
                    </div>
                </div>
                
                <!-- Barre de recherche centrée (cachée sur mobile) -->
                <div class="hidden lg:flex flex-1 max-w-xl mx-8">
                    <div class="relative w-full">
                        <input 
                            type="text" 
                            placeholder="Rechercher un produit..." 
                            class="w-full px-4 py-2 pl-10 bg-white/10 border border-white/20 rounded-lg text-white placeholder-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:bg-white/20 transition-all"
                        >
                        <i class="fas fa-search absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-300"></i>
                    </div>
                </div>
                
                <!-- Actions utilisateur -->
                <div class="flex items-center gap-3">
                    <!-- Notifications -->
                    <button class="relative w-10 h-10 flex items-center justify-center hover:bg-white/10 rounded-lg transition-colors group">
                        <i class="fas fa-bell text-lg group-hover:scale-110 transition-transform"></i>
                        <span class="absolute top-1 right-1 w-2 h-2 bg-red-500 rounded-full"></span>
                    </button>
                    
                    <!-- Panier -->
                    <a href="?page=marketplace/panier" class="relative w-10 h-10 flex items-center justify-center hover:bg-white/10 rounded-lg transition-colors group">
                        <i class="fas fa-shopping-cart text-lg group-hover:scale-110 transition-transform"></i>
                        <span class="absolute -top-1 -right-1 w-5 h-5 bg-red-500 rounded-full text-xs flex items-center justify-center font-bold">3</span>
                    </a>
                    
                    <!-- Profil utilisateur -->
                    <div class="flex items-center gap-2 bg-white/10 rounded-full px-3 py-1.5 backdrop-blur-sm hover:bg-white/20 transition-all cursor-pointer">
                        <div class="w-8 h-8 bg-gradient-to-r from-green-400 to-blue-500 rounded-full flex items-center justify-center">
                            <i class="fas fa-user text-white text-sm"></i>
                        </div>
                        <span class="font-medium hidden md:inline">Utilisateur</span>
                        <i class="fas fa-chevron-down text-xs"></i>
                    </div>
                </div>
            </div>
            
            <!-- Barre de recherche mobile -->
            <div class="lg:hidden px-4 pb-3">
                <div class="relative">
                    <input 
                        type="text" 
                        placeholder="Rechercher..." 
                        class="w-full px-4 py-2 pl-10 bg-white/10 border border-white/20 rounded-lg text-white placeholder-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-400"
                    >
                    <i class="fas fa-search absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-300"></i>
                </div>
            </div>
        </header>


        <div class="overlay" onclick="toggleSidebar()"></div>

        <!-- Contenu principal -->
        <div class="flex flex-1 overflow-hidden">
            <!-- Sidebar améliorée -->
            <nav class="sidebar w-72 bg-gradient-to-b from-gray-900 via-gray-800 to-gray-900 text-white shadow-2xl relative">
                <!-- Effet de particules -->
                <div class="absolute inset-0 opacity-10 pointer-events-none">
                    <div class="absolute top-10 left-10 w-2 h-2 bg-blue-400 rounded-full animate-pulse"></div>
                    <div class="absolute top-32 right-8 w-1 h-1 bg-purple-400 rounded-full animate-ping"></div>
                    <div class="absolute bottom-32 left-16 w-1.5 h-1.5 bg-green-400 rounded-full animate-pulse"></div>
                </div>
                
                <div class="relative p-6 z-10 h-full overflow-y-auto">
                    <!-- Menu title -->
                    <div class="mb-8">
                        <h2 class="text-lg font-semibold text-gray-300 mb-2">Navigation</h2>
                        <div class="w-12 h-0.5 bg-gradient-to-r from-blue-400 to-purple-500 rounded-full"></div>
                    </div>
                    
                    <!-- Menu items -->
                    <div class="space-y-2">
                        
                        <a href="?page=marketplace/catalogue" class="nav-item ${param.page == 'marketplace/catalogue' ? 'active' : ''} group relative py-3 px-4 rounded-xl flex items-center gap-3 hover:bg-gradient-to-r hover:from-blue-600/20 hover:to-purple-600/20 transition-all duration-300 hover:transform hover:scale-105">
                            <div class="w-10 h-10 bg-gradient-to-r from-indigo-500 to-indigo-600 rounded-lg flex items-center justify-center shadow-md group-hover:shadow-indigo-500/25 transition-shadow duration-300">
                                <i class="fas fa-th-large text-white"></i>
                            </div>
                            <span class="font-medium group-hover:text-indigo-300 transition-colors duration-300">Catalogue</span>
                        </a>
                        
                        <a href="?page=marketplace/panier" class="nav-item ${param.page == 'marketplace/panier' ? 'active' : ''} group relative py-3 px-4 rounded-xl flex items-center gap-3 hover:bg-gradient-to-r hover:from-green-600/20 hover:to-emerald-600/20 transition-all duration-300 hover:transform hover:scale-105">
                            <div class="w-10 h-10 bg-gradient-to-r from-green-500 to-emerald-600 rounded-lg flex items-center justify-center shadow-md group-hover:shadow-green-500/25 transition-shadow duration-300 relative">
                                <i class="fas fa-shopping-cart text-white"></i>
                                <span class="absolute -top-1 -right-1 w-4 h-4 bg-red-500 rounded-full text-xs flex items-center justify-center font-bold">3</span>
                            </div>
                            <span class="font-medium group-hover:text-green-300 transition-colors duration-300">Mon Panier</span>
                        </a>
                        
                        
                        
                        <a href="?page=commandes" class="nav-item ${param.page == 'commandes' ? 'active' : ''} group relative py-3 px-4 rounded-xl flex items-center gap-3 hover:bg-gradient-to-r hover:from-orange-600/20 hover:to-red-600/20 transition-all duration-300 hover:transform hover:scale-105">
                            <div class="w-10 h-10 bg-gradient-to-r from-orange-500 to-red-600 rounded-lg flex items-center justify-center shadow-md group-hover:shadow-orange-500/25 transition-shadow duration-300">
                                <i class="fas fa-box text-white"></i>
                            </div>
                            <span class="font-medium group-hover:text-orange-300 transition-colors duration-300">Mes Commandes</span>
                        </a>
                        
                        <div class="my-6 border-t border-gray-700"></div>


                        <a href="?page=profil" class="nav-item ${param.page == 'profil' ? 'active' : ''} group relative py-3 px-4 rounded-xl flex items-center gap-3 hover:bg-gradient-to-r hover:from-purple-600/20 hover:to-pink-600/20 transition-all duration-300 hover:transform hover:scale-105">
                            <div class="w-10 h-10 bg-gradient-to-r from-purple-500 to-pink-600 rounded-lg flex items-center justify-center shadow-md group-hover:shadow-purple-500/25 transition-shadow duration-300">
                                <i class="fas fa-user text-white"></i>
                            </div>
                            <span class="font-medium group-hover:text-purple-300 transition-colors duration-300">Mon Profil</span>
                        </a> 
                        
                        <a href="/logout" class="nav-item group relative py-3 px-4 rounded-xl flex items-center gap-3 hover:bg-gradient-to-r hover:from-red-600/20 hover:to-red-700/20 transition-all duration-300">
                            <div class="w-10 h-10 bg-gradient-to-r from-red-500 to-red-600 rounded-lg flex items-center justify-center shadow-md">
                                <i class="fas fa-sign-out-alt text-white"></i>
                            </div>
                            <span class="font-medium group-hover:text-red-300 transition-colors duration-300">Déconnexion</span>
                        </a>
                    </div>
                </div>
            </nav>
            

            <!-- Zone de contenu principale -->
            <main class="flex-1 overflow-auto p-4 md:p-6 bg-gray-50">
                    <div class="animate-fade-in">
                        <c:choose>
                            <c:when test="${param.page == 'marketplace/panier'}">
                                <c:import url="/marketplace/panier" />
                            </c:when>
                            <c:when test="${param.page == 'details'}">
                                <c:import url="/marketplace/produit/details?id=${param.id}" />
                            </c:when>
                            <c:when test="${param.page == 'profil'}">
                                <c:import url="/profil"/>
                            </c:when>
                            <c:when test="${param.page == 'catalogue'}">
                                <c:import url="/marketplace/catalogue${param.q != null ? '?q=' + param.q : ''}" />
                            </c:when>
                            <c:otherwise>
                                <c:import url="/marketplace/catalogue"/>
                            </c:otherwise>
                        </c:choose>
                        
                    </div>
            </main>
        </div>
    </div>

    <script>
        function toggleSidebar() {
            const sidebar = document.querySelector('.sidebar');
            const overlay = document.querySelector('.overlay');
            sidebar.classList.toggle('open');
            overlay.classList.toggle('show');
        }
        
        // Fermer la sidebar au clic sur un lien (mobile)
        document.querySelectorAll('.sidebar a').forEach(link => {
            link.addEventListener('click', () => {
                if (window.innerWidth < 768) {
                    toggleSidebar();
                }
            });
        });
    </script>
</body>
</html>