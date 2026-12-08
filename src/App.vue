<script setup>
    import { ref, computed } from 'vue'
    // import HelloWorld from './components/HelloWorld.vue'
    import Header from './components/Header.vue'
    //import Sidebar from './components/Sidebar.vue'
    import Sidebar from './components/SidebarDinamico.vue'
    import { useRoute } from 'vue-router';
    //import MainContent from './components/MainContent.vue'

    const sidebarAbierto = ref(false)
    const route = useRoute()
    const esLogin = computed(() => route.path === '/')
</script>

<template>
    <!-- <HelloWorld /> -->
    <!-- <div class="app-container">
        <Header />
        <div class="layout-body">
            <Sidebar />
            <MainContent />
        </div>
    </div> -->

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

    .content-area {
        flex: 1;
        padding: 30px;
        min-height: calc(100vh - 130px);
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
