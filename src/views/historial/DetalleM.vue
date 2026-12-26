<script setup>
    import { ref, reactive, onMounted } from 'vue'
    import { apiGet, apiPost } from '../../services/api'
    import HeaderModule from '../../components/HeaderModule.vue'
    import BarraBotones from '../../components/BarraBotones.vue'
    import FormularioHistorialDetalleM from '../../components/FormularioHistorialDetalleM.vue'
    import TablaHistorialDetalleM from '../../components/TablaHistorialDetalleM.vue'
    import ModalConfirmacion from '../../components/ModalConfirmacion.vue'
    import ModalEditarMedicamento from '../../components/ModalEditarMedicamento.vue'
    import { useNotification } from '../../composables/useNotification'
    import { useRoute } from 'vue-router'

    const modo = ref('')
    const usuarioNombre = ref('')
    const idUsuario = ref(null)
    const route = useRoute()
    const idClase = route.meta.idClase
    const registrosConsultados = ref([])
    const mostrarModal = ref(false)
    const { success, error, warning, info } = useNotification()

    const idAEliminar = ref(null)
    const mensajeEliminar = ref('')

    // Estado de edición
    const modalEditarVisible = ref(false)
    const registroAEditando = ref(null)

    // Estado de consulta
    const fechaInicio = ref('')
    const fechaFin = ref('')
    const paginaActual = ref(1)
    const totalPaginas = ref(0)
    const cargando = ref(false)
    const exportando = ref(false)

    const cambiarModo = (nuevoModo) => {
        modo.value = nuevoModo
        if (nuevoModo === 'consultar') {
            // Default: últimos 30 días
            const hoy = new Date()
            const hace30 = new Date()
            hace30.setDate(hoy.getDate() - 30)
            fechaFin.value = hoy.toISOString().split('T')[0]
            fechaInicio.value = hace30.toISOString().split('T')[0]
            paginaActual.value = 1

            cargarRegistros()
        }
    }

    const cargarRegistros = async () => {
    // Validaciones en el frontend antes de llamar al endpoint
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

        cargando.value = true
        try {
            const data = await apiPost('listar_medicamentos.php', {
                fecha_inicio: fechaInicio.value,
                fecha_fin: fechaFin.value,
                pagina: paginaActual.value,
                idClase: idClase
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
            const data = await apiPost('agregar_medicamentos.php', payload)
            
            if (data && data.status === 'success') {
                success(data.mensaje)
                modo.value = ''  // Vuelve al estado inicial (oculta el formulario)
            } else {
                error(data?.mensaje || 'Error al guardar')
            }
        } catch (err) {
            console.error('Error al guardar historial de medicamentos:', err)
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
        mensajeEliminar.value = `¿Está seguro de eliminar el registro de medicamento del animal ${reg.animal}, con fecha ${reg.fecha}?`
        mostrarModal.value = true
    }

    const confirmarEliminar = async () => {
        if (!idAEliminar.value) return
        try {
            const data = await apiPost('eliminar_medicamento.php', { id: idAEliminar.value })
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
            const response = await fetch(`${import.meta.env.VITE_API_BASE}/exportar_medicamentos.php`, {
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
            link.download = `Medicamentos_animales_${fechaInicio.value}_a_${fechaFin.value}.xls`
            link.click()
            URL.revokeObjectURL(url)

            success('Archivo Excel generado')
        } catch (err) {
            error(err.message || 'Error al exportar')
        } finally {
            exportando.value = false
        }
    }

    // Edición
    const pedirEditar = (reg) => {
        registroAEditando.value = reg
        modalEditarVisible.value = true
    }

    const cerrarEditar = () => {
        modalEditarVisible.value = false
        registroAEditando.value = null
    }

    const confirmarEditar = async (payload) => {
        try {
            const data = await apiPost('editar_medicamentos.php', payload)
            if (data && data.status === 'success') {
                success(data.mensaje || 'Registro actualizado')
                cerrarEditar()
                cargarRegistros()
            } else {
                error(data?.mensaje || 'Error al actualizar')
            }
        } catch (err) {
            error(err.message || 'Error al actualizar')
        }
    }

    onMounted(() => {
        const datos = localStorage.getItem('usuario')
        //console.log(datos)
        if (datos) {
            const parsed = JSON.parse(datos)
            usuarioNombre.value = parsed.nombre || ''
            idUsuario.value = parsed.id || null
        }
    })

</script>

<template>
    <div class="view-container">
        <HeaderModule />

        <BarraBotones 
        :modo="modo" 
        @cambiar-modo="cambiarModo" 
        />

        <div class="contenedor-formulario" v-if="modo === 'crear'">
            <FormularioHistorialDetalleM 
                :usuario-nombre="usuarioNombre"
                :id-usuario="idUsuario"
                @guardar="guardarRegistros"
            />
        </div>

        <!-- Solo aparece si se hizo clic en Consultar -->
        <div v-else-if="modo === 'consultar'" class="seccion-consulta">
            <!-- Filtro de fechas -->
            <div class="filtros-consulta">
                <div class="filtro-campo">
                    <label>Desde:</label>
                    <input type="date" v-model="fechaInicio" class="input-fecha">
                </div>
                <div class="filtro-campo">
                    <label>Hasta:</label>
                    <input type="date" v-model="fechaFin" class="input-fecha">
                </div>
                <button class="btn-consultar" @click="cargarRegistros" :disabled="cargando">
                    {{ cargando ? 'Consultando...' : 'Filtrar por rango de fechas' }}
                </button>
                <button class="btn-exportar" @click="exportarExcel" :disabled="exportando">
                    {{ exportando ? 'Generando...' : 'Exportar a Excel' }}
                </button>
            </div>

            <!-- Tabla de resultados -->
            <TablaHistorialDetalleM 
                :registros="registrosConsultados" 
                :modo="modo"
                @eliminar="pedirEliminar"
                @editar="pedirEditar" 
            />

            <!-- Paginación -->
            <div v-if="totalPaginas > 1" class="paginacion">
                <button 
                class="btn-pagina" 
                :disabled="paginaActual <= 1"
                @click="cambiarPagina(paginaActual - 1)"
                >
                ‹ Anterior
                </button>

                <button
                v-for="p in totalPaginas"
                :key="p"
                class="btn-pagina"
                :class="{ activa: p === paginaActual }"
                @click="cambiarPagina(p)"
                >
                {{ p }}
                </button>

                <button 
                class="btn-pagina" 
                :disabled="paginaActual >= totalPaginas"
                @click="cambiarPagina(paginaActual + 1)"
                >
                Siguiente ›
                </button>
            </div>

            <p v-if="!cargando && registrosConsultados.length === 0" class="sin-resultados">
                No hay registros en el rango seleccionado
            </p>
        </div>

        <!-- Modal de confirmación -->
        <ModalConfirmacion
        :visible="mostrarModal"
        :mensaje="mensajeEliminar"
        @cerrar="mostrarModal = false"
        @aceptar="confirmarEliminar"
        />

        <ModalEditarMedicamento
            :visible="modalEditarVisible"
            :registro="registroAEditando"
            @cerrar="cerrarEditar"
            @guardar="confirmarEditar"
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
    }

    .contenedor-tabla {
        width: 100%;
        max-width: 100%;
        overflow-x: auto;
        margin-top: 20px;
    }

    .seccion-consulta {
        width: 100%;
    }

    .filtros-consulta {
        display: flex;
        flex-wrap: wrap;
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