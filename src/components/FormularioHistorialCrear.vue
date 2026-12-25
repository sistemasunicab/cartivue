<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { apiGet, apiPost } from '../services/api'
import { useRoute } from 'vue-router'
import TablaHistorial from './TablaHistorial.vue'
import SelectPersonalizado from './SelectPersonalizado.vue'
import { useNotification } from '../composables/useNotification'

const props = defineProps({
  usuarioNombre: String,
  idUsuario: [String, Number]
})

const route = useRoute()
//const idClase = route.meta.idClase
const { success, error, warning, info } = useNotification()

//defineEmits(['guardar', 'nuevo-producto'])
const emit = defineEmits(['guardar', 'nuevo-producto'])

const productos = ref([])
const origenes = ref([])
const padres = ref([])
const madres = ref([])

const form = reactive({
  fecha: new Date().toISOString().split('T')[0],
  id_padre: null,
  id_madre: null,
  id_producto: null,
  id_origen: 0,
  observaciones: '',
  fecha_vencimiento: ''
})

const registros = ref([])

const agregarRegistro = () => {
  if (!form.id_producto || form.id_producto == 0) {
    warning('Debe seleccionar un animal')
    return
  }
  if (!form.fecha) {
    warning('Debe ingresar la fecha')
    return
  }
  if (form.id_padre == null && form.id_padre == undefined && form.id_padre == '') {
    warning('Debe seleccionar un padre')
    return
  }
  if (form.id_madre == null && form.id_madre == undefined && form.id_madre == '') {
    warning('Debe seleccionar una madre')
    return
  }
  if (form.id_origen == null && form.id_origen == undefined && form.id_origen == '') {
    warning('Debe seleccionar un origen')
    return
  }
  if (form.id_producto == form.id_padre) {
    error('El animal seleccionado no debe ser el mismo padre')
    return
  }
  if (form.id_producto == form.id_madre) {
    error('El animal seleccionado no debe ser la misma madre')
    return
  }
  if (form.id_padre == form.id_madre) {
    if (form.id_padre != 0 && form.id_madre != 0) {
      error('El padre y la madre no deben ser el mismo')
      return
    }
    
  }

  const producto = productos.value.find(p => p.valor === form.id_producto)
  const padre = padres.value.find(p => p.valor === form.id_padre)
  const madre = madres.value.find(m => m.valor === form.id_madre)
  const origen = origenes.value.find(o => o.valor === form.id_origen)

  if (registros.value.length > 0) {
    const base = registros.value[0]
    const id_base = '' + base.id_producto + base.id_padre + base.id_madre
    const id_registro = '' + form.id_producto + form.id_padre + form.id_madre

    if (id_base == id_registro) {
      warning(
        'El historial para el animal ' + producto.texto +'\n' +
        'con padre ' + padre.texto + ' y madre ' + madre.texto + ' ya existe.'
      )
      return
    }
  }

  registros.value.push({
    // Encabezado
    animal: producto.texto,
    id_animal: form.id_producto,
    fecha: form.fecha,
    padre: padre.texto,
    id_padre: form.id_padre,
    madre: madre.texto,
    id_madre: form.id_madre,
    origen: origen.texto,
    id_origen: form.id_origen,
    usuario: props.usuarioNombre,
    id_usuario: props.idUsuario
  })
  //console.log(registros);

  form.id_producto = null
  form.id_padre = null
  form.id_madre = null
  form.id_origen = 0
  form.observaciones = ''
}

const eliminarRegistro = (index) => {
  registros.value.splice(index, 1)
}

// Funciones para crear nuevos elementos desde SelectPersonalizado
const crearOrigen = async (nombre) => {
  try {
    const data = await apiPost('agregar_item.php', {
      tabla: 'tbl_origenes',
      nombre
    })
    if (data.status === 'success') {
      origenes.value.push({ valor: data.data.id, texto: nombre })
      form.id_origen = data.data.id
    }
  } catch (err) {
    console.error('Error al crear origen:', err)
  }
}

const guardarInventario = () => {
  emit('guardar', {
    registros: registros.value.map(r => ({
      id_inventario: r.id_animal,
      id_inventario_padre: r.id_padre,
      id_inventario_madre: r.id_madre,
      id_usuario: r.id_usuario,
      id_origen: r.id_origen,
      fecha: form.fecha
    }))
  })
}

onMounted(async () => {
  try {
    const [resProd, resOri] = await Promise.all([
      apiGet('listar_animales_inventario.php'),
      apiPost('listar_items.php', { tabla: 'tbl_origenes' })
    ])

    if (resProd.status === 'success') {
      productos.value = resProd.items || []
      padres.value = resProd.items || []
      madres.value = resProd.items || []
    }
    if (resOri.status === 'success') origenes.value = resOri.items || []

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
          <label>Animal:</label>
          <SelectPersonalizado
            v-model="form.id_producto"
            :opciones="productos"
            :placeholder="'Seleccione producto animal'"
            :creatable="false"
          />
        </div>
        <div class="celda">
          <label>Fecha:</label>
          <input type="date" v-model="form.fecha" class="input-text">
        </div>
        <div class="celda">
          <label>Usuario:</label>
          <input type="text" :value="usuarioNombre" class="input-text readonly" readonly>
        </div>
        <div class="celda">
          <label>Padre:</label>
          <SelectPersonalizado
            v-model="form.id_padre"
            :opciones="padres"
            :placeholder="'Seleccione padre'"
            :creatable="false"
          />
        </div>
        <div class="celda">
          <label>Madre:</label>
          <SelectPersonalizado
            v-model="form.id_madre"
            :opciones="madres"
            :placeholder="'Seleccione madre'"
            :creatable="false"
          />
        </div>
        <div class="celda">
          <label>Origen:</label>
          <SelectPersonalizado
            v-model="form.id_origen"
            :opciones="origenes"
            :placeholder="'Buscar o crear origen...'"
            @crear="crearOrigen"
          />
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
    <TablaHistorial 
      :registros="registros" 
      @eliminar="eliminarRegistro" 
    />

    <!-- Botón Guardar -->
    <div class="fila-guardar">
      <button type="button" class="btn-guardar"  @click="guardarInventario">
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