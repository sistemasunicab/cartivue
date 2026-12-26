<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { apiGet, apiPost } from '../services/api'
import { useRoute } from 'vue-router'
import TablaHistorialDetalleP from './TablaHistorialDetalleP.vue'
import SelectPersonalizado from './SelectPersonalizado.vue'
import { useNotification } from '../composables/useNotification'

const props = defineProps({
  usuarioNombre: String,
  idUsuario: [String, Number]
})

const route = useRoute()
const idClase = route.meta.idClase
const { success, error, warning, info } = useNotification()

//defineEmits(['guardar', 'nuevo-producto'])
const emit = defineEmits(['guardar'])

const animales = ref([])

const form = reactive({
  fecha: new Date().toISOString().split('T')[0],
  fecha_concepcion: new Date().toISOString().split('T')[0],
  fecha_parto: new Date().toISOString().split('T')[0],
  cantidad_nacimientos: 0,
  cantidad_muertes: 0,
  id_historial: null,
  animal: '',
  observaciones: ''
})

const registros = ref([])

const agregarRegistro = () => {
  if (!form.id_historial) {
    warning('Debe seleccionar un animal')
    return
  }

  if (!form.fecha_concepcion) {
    warning('Debe ingresar la fecha de concepción')
    return
  }

  if (!form.fecha_parto) {
    warning('Debe ingresar la fecha de parto')
    return
  }

  if (!form.cantidad_nacimientos || form.cantidad_nacimientos <= 0) {
    warning('La cantidad de nacimientos debe ser mayor a cero')
    return
  }

  if (form.cantidad_partos < 0) {
    warning('La cantidad de partos no debe ser negativa')
    return
  }

  if (form.fecha_parto != '' && form.fecha_concepcion > form.fecha_parto) {
      warning('La fecha de concepción no puede ser mayor que la fecha de parto')
      return
  }

  const animal = animales.value.find(a => a.valor === form.id_historial)
  
  if (registros.value.length > 0) {
    const base = registros.value[0]
    const errores = []

    if (form.fecha_concepcion == base.fecha_concepcion) errores.push('Fecha concepcón')
    if (form.id_historial == base.id_historial) errores.push('Animal')
    
    if (errores.length > 0) {
      warning(
        'Ya existe un registro para el animal ' + animal.texto + '\n' +
        'y la misma fecha de concepción: ' + form.fecha_concepcion + '.'
      )
      return
    }
  }
  
  registros.value.push({
    animal: animal.texto,
    id_historial: form.id_historial,
    usuario: props.usuarioNombre,
    id_usuario: props.idUsuario,
    fecha_concepcion: form.fecha_concepcion,
    fecha_parto: form.fecha_parto,
    cantidad_nacimientos: form.cantidad_nacimientos,
    cantidad_muertes: form.cantidad_muertes,
    observaciones: form.observaciones,
    fecha: form.fecha
  })
  //console.log(registros);

  form.cantidad_nacimientos = 1
  form.cantidad_muertes = 0
  form.observaciones = ''
}

const eliminarRegistro = (index) => {
  registros.value.splice(index, 1)
}

const guardarParto = () => {
  emit('guardar', {
    registros: registros.value.map(r => ({
      id_historial: r.id_historial,
      id_usuario: r.id_usuario,
      fecha_concepcion: r.fecha_concepcion,
      fecha_parto: r.fecha_parto,
      cantidad_nacimientos: r.cantidad_nacimientos,
      cantidad_muertes: r.cantidad_muertes,
      observaciones: r.observaciones || '',
      fecha: r.fecha,
    }))
  })
}

onMounted(async () => {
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
  <div class="formulario-inventario">
    <!-- Sección beige: Datos generales -->
    <div class="seccion seccion-general">
      <div class="grid-form">
        <div class="celda">
          <label>Fecha:</label>
          <input type="date" v-model="form.fecha" class="input-text">
        </div>
        <div class="celda">
          <label>Usuario:</label>
          <input type="text" :value="usuarioNombre" class="input-text readonly" readonly>
        </div>
        <div class="celda celda-ancha">
          <label>Animal:</label>
          <SelectPersonalizado
              v-model="form.id_historial"
              :opciones="animales"
              :placeholder="'Seleccione animal'"
              :creatable="false"
          />
        </div>
      </div>
    </div>

    <!-- Sección verde: Datos del producto -->
    <div class="seccion seccion-producto">
      <div class="grid-form">
        <div class="celda">
          <label>Fecha Concepción:</label>
          <input type="date" v-model="form.fecha_concepcion" class="input-text">
        </div>
        <div class="celda">
          <label>Fecha Parto:</label>
          <input type="date" v-model="form.fecha_parto" class="input-text">
        </div>
        <div class="celda">
          <label>Cantidad Nacimientos:</label>
          <input type="number" v-model="form.cantidad_nacimientos" class="input-text" min="1">
        </div>
        <div class="celda">
          <label>Cantidad Muertes:</label>
          <input type="number" v-model="form.cantidad_muertes" class="input-text" min="0">
        </div>
        <div class="celda celda-ancha">
          <label>Observaciones:</label>
          <input type="text" v-model="form.observaciones" class="input-text">
        </div>
      </div>
    </div>

    <!-- Botón agregar -->
    <div class="fila-agregar">
      <button type="button" class="btn-agregar" @click="agregarRegistro" title="Agregar">
        <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
          <line x1="12" y1="5" x2="12" y2="19"></line>
          <line x1="5" y1="12" x2="19" y2="12"></line>
        </svg>
      </button>
    </div>

    <!-- Tabla -->
    <TablaHistorialDetalleP 
      :registros="registros" 
      @eliminar="eliminarRegistro" 
    />

    <!-- Botón Guardar -->
    <div class="fila-guardar">
      <button type="button" class="btn-guardar"  @click="guardarParto">
        Guardar
      </button>
    </div>
  </div>
</template>

<style scoped>
.formulario-inventario {
  display: flex;
  flex-direction: column;
  gap: 20px;
  width: 100%;
  max-width: 100vw;   /* límite absoluto al viewport, relativo, responsive */
  overflow-x: hidden;
}

.seccion {
  border-radius: 16px;
  padding: 25px;
}

.seccion-general {
  background: #fdebd0;
  border: 2px solid #f0c27a;
}

.seccion-producto {
  background: #e8f5e9;
  border: 2px solid #a5d6a7;
}

.grid-form {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 20px 25px;
  align-items: end;
}

.celda {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.celda label {
  font-weight: 600;
  color: #333;
  font-size: 14px;
}

.celda-ancha {
  grid-column: 1 / -1;
  flex-direction: row;
  align-items: center;
  gap: 15px;
}

.celda-ancha label {
  flex-shrink: 0;
  white-space: nowrap;
}

.celda-ancha .input-text {
  flex: 1;
}

.campo-radio {
  display: flex;
  gap: 25px;
  align-items: center;
  padding-bottom: 10px;
}

.radio-label {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  font-weight: 600;
  color: #333;
  font-size: 15px;
}

.radio-label input[type="radio"] {
  display: none;
}

.radio-custom {
  width: 20px;
  height: 20px;
  border: 2px solid #2d5016;
  border-radius: 50%;
  display: inline-block;
  position: relative;
}

.radio-label input[type="radio"]:checked + .radio-custom::after {
  content: '';
  position: absolute;
  top: 3px;
  left: 3px;
  width: 10px;
  height: 10px;
  background: #2d5016;
  border-radius: 50%;
}

.input-text,
.input-select {
  padding: 10px 12px;
  border: 2px solid #ccc;
  border-radius: 8px;
  font-size: 14px;
  background: white;
  transition: border-color 0.2s;
  width: 100%;
  box-sizing: border-box;
}

.input-text:focus,
.input-select:focus {
  outline: none;
  border-color: #2d5016;
}

.input-text.readonly,
.input-select.readonly {
  background: #e0e0e0;
  color: #555;
  cursor: not-allowed;
}

.btn-nuevo-producto {
  padding: 10px 16px;
  background: #e0e0e0;
  border: 2px solid #999;
  border-radius: 8px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 600;
  color: #333;
  width: 100%;
  box-sizing: border-box;
  margin-top: 0;
}

.btn-nuevo-producto:hover {
  background: #d0d0d0;
}

.fila-agregar {
  display: flex;
  justify-content: flex-end;
  margin-top: -10px;
}

.btn-agregar {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  background: #2d5016;
  color: white;
  border: none;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s;
  flex-shrink: 0;
}

.btn-agregar:hover {
  background: #1e3a0f;
  transform: scale(1.1);
}

.fila-guardar {
  display: flex;
  justify-content: flex-end;
  margin-top: 10px;
}

.btn-guardar {
  padding: 12px 35px;
  background: #1a5276;
  color: white;
  border: none;
  border-radius: 10px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: background 0.2s;
}

.btn-guardar:hover {
  background: #154360;
}

/* Forzar que el SelectCreatable se comporte igual que los inputs nativos */
.celda :deep(.select-creatable) {
  margin-bottom: 0;
}

.celda :deep(.select-label) {
  display: none; /* Ocultar el label interno del componente */
}

.celda :deep(.select-input) {
  padding: 10px 12px;
  border: 2px solid #ccc;
  border-radius: 8px;
  font-size: 14px;
  background: white;
  width: 100%;
  box-sizing: border-box;
  transition: border-color 0.2s;
}

.celda :deep(.select-input:focus) {
  outline: none;
  border-color: #2d5016;
}

.celda-ancha :deep(.select-creatable) {
  flex: 1;
}

@media (max-width: 768px) {
  .grid-form {
    grid-template-columns: 1fr !important;
  }

  .celda-ancha {
    grid-column: 1 / -1 !important;
  }

  .seccion {
    padding: 15px;
  }
}
</style>