<script setup>
    import { ref, computed } from 'vue'
    // import HelloWorld from './components/HelloWorld.vue'
    import Header from './components/Header.vue'
    //import Sidebar from './components/Sidebar.vue'
    import Sidebar from './components/SidebarDinamico.vue'
    import NotificationToast from './components/NotificationToast.vue'
    import { useRoute } from 'vue-router';
    //import MainContent from './components/MainContent.vue'

    const sidebarAbierto = ref(false)
    const route = useRoute()
    const esLogin = computed(() => route.path === '/')
</script>

<template>
    <div class="app-layout">
        <template v-if="!esLogin">
            <Header @toggle-sidebar="sidebarAbierto = !sidebarAbierto" />
            <div class="body-layout">
                <Sidebar :abierto="sidebarAbierto" @cerrar="sidebarAbierto = false" />
                
                <main class="content-area">
                    <RouterView />
                </main>
            </div>
        </template>
        <template v-else>
            <RouterView />
        </template>

        <NotificationToast />
    </div>
</template>

<style scoped>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, sans-serif;
        background: #f0f0f0;
    }

    .app-layout {
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .body-layout {
        display: flex;
        flex: 1;
        position: relative;
    }

    /*
    Con min-width:0 ese flex item deja de estirarse por el contenido y se queda en el ancho disponible (viewport − sidebar). 
    A partir de ahí, view-container, .formulario-inventario y .tabla-container (con su overflow-x:auto) hacen su trabajo 
    y el scroll queda dentro de la tabla. Sin esa línea, lo que ponga en el formulario o la tabla es cosmético: la propagación ya ocurrió arriba.
    */
    .content-area {
        flex: 1;
        padding: 30px;
        min-height: calc(100vh - 130px);
        min-width: 0;
    }

    /* Responsive: ocultar sidebar en móvil */
    @media (max-width: 768px) {
        .body-layout {
            flex-direction: column;
        }
        
        .content-area {
            padding: 15px;
        }
    }
</style>
