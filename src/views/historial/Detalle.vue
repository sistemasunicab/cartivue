<script setup>
    import { ref, reactive, onMounted } from 'vue'
    import { apiGet, apiPost } from '../../services/api'
    import HeaderModule from '../../components/HeaderModule.vue'
    import BarraBotonesHistorial from '../../components/BarraBotonesHistorial.vue'
    import ModalConfirmacion from '../../components/ModalConfirmacion.vue'
    import { useNotification } from '../../composables/useNotification'
    import { useRoute } from 'vue-router'
    import SelectPersonalizado from '../../components/SelectPersonalizado.vue'
    import FormularioHistorialDetalleN from '../../components/FormularioHistorialDetalleN.vue'

    const modo = ref('')
    const modoSecundario = ref('')
    const usuarioNombre = ref('')
    const idUsuario = ref(null)
    const route = useRoute()
    const idClase = route.meta.idClase
    const registrosConsultados = ref([])
    const mostrarModal = ref(false)
    const { success, error, warning, info } = useNotification()

    const idAEliminar = ref(null)
    const mensajeEliminar = ref('')

    // Estado de consulta
    const paginaActual = ref(1)
    const totalPaginas = ref(0)
    const cargando = ref(false)
    const exportando = ref(false)

    const animales = ref([])

    const form = reactive({
        id_historial: null,
        animal: ''
    })

    const cambiarModo = (nuevoModo) => {
        modo.value = nuevoModo
    }

    const cambiarModoSecundario = (nuevoModo) => {
        if (!form.id_historial) {
            warning('Debe seleccionar un animal')
            return
        }

        const animal = animales.value.find(a => a.valor === form.id_historial)
        form.animal = animal.texto
        modoSecundario.value = nuevoModo
        if (nuevoModo === 'nacimientos') {
            paginaActual.value = 1

            //cargarRegistrosNacimientos()
        }
    }

    const cargarRegistros = async () => {
        // Validaciones en el frontend antes de llamar al endpoint
        /*if (!fechaInicio.value || !fechaFin.value) {
            warning('Debe seleccionar la fecha de inicio y la fecha de fin')
            return
        }
        if (fechaInicio.value > fechaFin.value) {
            warning('La fecha de inicio no puede ser mayor que la fecha de fin')
            return
        }
        const diffDias = (new Date(fechaFin.value) - new Date(fechaInicio.value)) / 86400000
        if (diffDias > 90) {
            warning('El rango de fechas no puede superar los 90 días')
            return
        }*/

        cargando.value = true
        try {
            const data = await apiPost('listar_nacimientos.php', {
                id_historial: fechaInicio.value,
                pagina: paginaActual.value
            })

            if (data && data.status === 'success') {
                registrosConsultados.value = data.data || []
                //console.log(registrosConsultados)
                totalPaginas.value = data.total_paginas || 0
            } else {
                error(data?.mensaje || 'Error al consultar')
            }
        } catch (err) {
            error(err.message || 'Error al consultar')
        } finally {
            cargando.value = false
        }
    }

    const guardarRegistros = async (payload) => {
        try {
            console.log(payload)
            const data = await apiPost('agregar_historial.php', payload)
            
            if (data && data.status === 'success') {
                success(data.mensaje)
                modo.value = 'crear'  // Vuelve al estado inicial (oculta el formulario)
            } else {
                error(data?.mensaje || 'Error al guardar')
            }
        } catch (err) {
            console.error('Error al guardar historial:', err)
            error(err.message || 'Error al guardar')
        }
    }

    const cambiarPagina = (n) => {
        if (n < 1 || n > totalPaginas.value) return
        paginaActual.value = n
        cargarRegistros()
    }

    const pedirEliminar = (index) => {
        const reg = registrosConsultados.value[index]
        if (!reg) return
        idAEliminar.value = reg.id
        mensajeEliminar.value = `¿Está seguro de eliminar el registro de inventario ${reg.producto}, con cantidad de ${reg.cantidad}, precio de ${reg.precio} y fecha ${reg.fecha}?`
        mostrarModal.value = true
    }

    const confirmarEliminar = async () => {
        if (!idAEliminar.value) return
        try {
            const data = await apiPost('eliminar_inventario_ac.php', { id: idAEliminar.value })
            if (data && data.status === 'success') {
                mostrarModal.value = false
                idAEliminar.value = null
                success("Registro eliminado con éxito")
                // Recargar la página actual para mantener consistencia con la paginación
                cargarRegistros()
            } else {
                error(data?.mensaje || 'Error al eliminar')
            }
        } catch (err) {
            error(err.message || 'Error al eliminar')
        }
    }

    const exportarExcel = async () => {
        if (!fechaInicio.value || !fechaFin.value) {
            warning('Debe seleccionar la fecha de inicio y la fecha de fin')
            return
        }
        if (fechaInicio.value > fechaFin.value) {
            warning('La fecha de inicio no puede ser mayor que la fecha de fin')
            return
        }
        const diffDias = (new Date(fechaFin.value) - new Date(fechaInicio.value)) / 86400000
        if (diffDias > 90) {
            warning('El rango de fechas no puede superar los 90 días')
            return
        }

        exportando.value = true

        try {
            const response = await fetch(`${import.meta.env.VITE_API_BASE}/exportar_hitorial.php`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    fecha_inicio: fechaInicio.value,
                    fecha_fin: fechaFin.value,
                    idClase: idClase
                })
            })

            if (!response.ok) {
                error('Error al exportar')
                return
            }

            const blob = await response.blob()
            const url = URL.createObjectURL(blob)
            const link = document.createElement('a')
            link.href = url
            link.download = `Inventario_animales_${fechaInicio.value}_a_${fechaFin.value}.xls`
            link.click()
            URL.revokeObjectURL(url)

            success('Archivo Excel generado')
        } catch (err) {
            error(err.message || 'Error al exportar')
        } finally {
            exportando.value = false
        }
    }

    onMounted(async () => {
        const datos = localStorage.getItem('usuario')
        //console.log(datos)
        if (datos) {
            const parsed = JSON.parse(datos)
            usuarioNombre.value = parsed.nombre || ''
            idUsuario.value = parsed.id || null
        }

        try {
            const [resProd] = await Promise.all([
            apiGet('listar_animales_historial.php'),
            ])

            if (resProd.status === 'success') {
            animales.value = resProd.items || []
            //padres.value = resProd.items || []
            //madres.value = resProd.items || []
            }

        } catch (err) {
            console.error('Error al cargar selects:', err)
        }
    })

</script>

<template>
    <div class="view-container">
        <HeaderModule />

        <BarraBotonesHistorial 
        :modo="modo" 
        @cambiar-modo="cambiarModo" 
        />

        <!-- Solo aparece si se hizo clic en Consultar -->
        <div v-if="modo === 'consultar-n'" class="seccion-consulta">
            <!-- Filtro de fechas -->
            <div class="filtros-consulta">
                <div class="filtro-campo">
                    <label>Animal:</label>
                    <SelectPersonalizado
                        v-model="form.id_historial"
                        :opciones="animales"
                        :placeholder="'Seleccione animal'"
                        :creatable="false"
                    />
                </div>
                <div class="filtro-campo">
                    <button class="btn-consultar" @click="cambiarModoSecundario('nacimientos')" :disabled="cargando">
                        {{ cargando ? 'Consultando...' : 'Consultar nacimientos' }}
                    </button>
                </div>
            </div>

            <div class="contenedor-formulario" v-if="modoSecundario === 'nacimientos'">
                <FormularioHistorialDetalleN 
                    :usuario-nombre="usuarioNombre"
                    :id-usuario="idUsuario"
                    :id-animal=form.id_historial
                    :animal=form.animal
                    @guardar="guardarRegistros"
                />
            </div>
        </div>

        <!-- Modal de confirmación -->
        <ModalConfirmacion
        :visible="mostrarModal"
        :mensaje="mensajeEliminar"
        @cerrar="mostrarModal = false"
        @aceptar="confirmarEliminar"
        />
    </div>    
</template>

<style scoped>
    .view-container {
        padding: 10px;
    }
    .contenedor-formulario {
        width: 100%;
        max-width: 100%;
        min-width: 0;
    }

    .contenedor-tabla {
        width: 100%;
        max-width: 100%;
        overflow-x: auto;
        margin-top: 20px;
    }

    .seccion-consulta {
        display: grid;
        width: 100%;
    }

    .filtros-consulta {
        /*display: flex;
        flex-wrap: wrap;*/
        grid-column: 1 / -1;
        flex-direction: row;
        align-items: center;
        gap: 15px;
        align-items: flex-end;
        background: #fdebd0;
        border: 2px solid #f0c27a;
        border-radius: 12px;
        padding: 18px 20px;
        margin-bottom: 15px;
    }

    .filtro-campo {
        display: flex;
        flex-direction: column;
        gap: 6px;
    }

    .filtro-campo label {
        font-weight: 600;
        color: #333;
        font-size: 14px;
    }

    .input-fecha {
        padding: 10px 12px;
        border: 2px solid #ccc;
        border-radius: 8px;
        font-size: 14px;
        box-sizing: border-box;
    }

    .input-fecha:focus {
        outline: none;
        border-color: #2d5016;
    }

    .btn-consultar {
        padding: 10px 24px;
        background: #31543C;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        letter-spacing: 1px;
        margin-top: 10px;
    }

    .btn-consultar:hover:not(:disabled) { background: #1e3a0f; }
    .btn-consultar:disabled { opacity: 0.6; cursor: not-allowed; }

    .paginacion {
        display: flex;
        flex-wrap: wrap;
        gap: 6px;
        justify-content: center;
        margin-top: 15px;
    }

    .btn-pagina {
        padding: 6px 12px;
        border: 1px solid #ccc;
        background: white;
        border-radius: 6px;
        cursor: pointer;
        font-size: 14px;
        min-width: 40px;
    }

    .btn-pagina:hover:not(:disabled):not(.activa) { background: #f0f0f0; }
    .btn-pagina:disabled { opacity: 0.4; cursor: not-allowed; }
    .btn-pagina.activa {
        background: #2d5016;
        color: white;
        border-color: #2d5016;
        font-weight: 600;
    }

    .sin-resultados {
        text-align: center;
        color: #666;
        font-style: italic;
        margin-top: 20px;
    }

    .btn-exportar {
        padding: 10px 24px;
        background: #1a5276;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
    }

    .btn-exportar:hover:not(:disabled) { background: #154360; }
    .btn-exportar:disabled { opacity: 0.6; cursor: not-allowed; }

    @media (max-width: 768px) {
        .filtros-consulta { flex-direction: column; align-items: stretch; }
    }
</style>