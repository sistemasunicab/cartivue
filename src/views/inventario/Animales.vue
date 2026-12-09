<script setup>
    import { ref, reactive, onMounted } from 'vue'
    import { apiGet, apiPost } from '../../services/api'
    import HeaderModule from '../../components/HeaderModule.vue';
    import SelectPersonalizado from '../../components/SelectPersonalizado.vue'
    import BarraBotones from '../../components/BarraBotones.vue'
    import FormularioInventarioAC from '../../components/FormularioInventarioAC.vue'
    import TablaInventario from '../../components/TablaInventario.vue'

    //Todo este bloque es para probar el select personalizado
    /*const items = ref([])

    const form = reactive({
        item: null
    })

    onMounted(async () => {
        //const data = await apiGet('prueba.php')
        const data = await apiPost('listar_items.php', { tabla: 'tbl_prueba' })
        if (data.status === 'success') {
            items.value = data.items
        }
    })

    const crearItem = async (nuevoItem) => {
        const data = await apiPost('agregar_item.php', { tabla: 'tbl_prueba', nombre: nuevoItem })
        if (data.status === 'success') {
            items.value.push({ valor: data.data.id, texto: nuevoItem })
            form.item = data.data.id
        }
    }

    const guardar = () => {
        console.log('Guardando:', form.item)
    }*/

    const modo = ref('')
    const usuarioNombre = ref('')
    const registrosConsultados = ref([])

    const cambiarModo = (nuevoModo) => {
        modo.value = nuevoModo
        if (nuevoModo === 'consultar') {
            cargarRegistros()
        }
    }

    const cargarRegistros = () => {
    // Aquí se hará el llamado al backend para consultar registros
    // Por ahora datos de ejemplo
    registrosConsultados.value = [
        {
        id_producto: 1,
        producto: 'Vaca Holstein',
        usuario: 'JULIÁN MESA',
        cantidad: 5,
        precio: 3500000,
        fecha: '2026-12-08',
        observaciones: 'Compra inicial'
        }
    ]
    }

    const guardarRegistros = (registros) => {
        console.log('Registros a guardar:', registros)
        // Aquí se enviarán al backend
    }

    const eliminarRegistroConsultado = (index) => {
        registrosConsultados.value.splice(index, 1)
    }

    const abrirModalProducto = () => {
        // Aquí se abriría el modal para crear un nuevo producto
        console.log('Abrir modal nuevo producto')
    }

    onMounted(() => {
        const datos = localStorage.getItem('usuario')
        if (datos) {
            const parsed = JSON.parse(datos)
            usuarioNombre.value = parsed.nombre || ''
        }
    })

</script>

<template>
    <div class="view-container">
        <HeaderModule />
        
        <!-- Aquí va el contenido específico de la vista -->
        <BarraBotones 
        :modo="modo" 
        @cambiar-modo="cambiarModo" 
        />
        
        <!-- Solo aparece si se hizo clic en Crear -->
        <FormularioInventarioAC 
        v-if="modo === 'crear'"
        :usuario-nombre="usuarioNombre"
        @guardar="guardarRegistros"
        @nuevo-producto="abrirModalProducto"
        />
        
        <!-- Solo aparece si se hizo clic en Consultar -->
        <TablaInventario 
        v-else-if="modo === 'consultar'"
        :registros="registrosConsultados" 
        @eliminar="eliminarRegistroConsultado" 
        />

        <!-- <form @submit.prevent="guardar">
            <SelectPersonalizado
            v-model="form.item"
            :opciones="items"
            label="Item"
            placeholder="Buscar o crear item..."
            @crear="crearItem"
            />
            
            <button type="submit">Guardar</button>
        </form> -->
    </div>
</template>

<style scoped>
    .view-container {
        padding: 10px;
    }
</style>