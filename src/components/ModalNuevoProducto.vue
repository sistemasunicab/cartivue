<script setup>
import { ref, reactive, computed, watch } from 'vue'
import { apiGet, apiPost } from '../services/api'
import SelectPersonalizado from './SelectPersonalizado.vue'

const props = defineProps({
  visible: Boolean,
  idCategoria: [Number, String]
})

const emit = defineEmits(['cerrar', 'producto-creado', 'ubicacion-creada'])

const form = reactive({
  producto: '',
  unidad: '',
  id_ubicacion: null
})

//const consecutivo = ref(0)
const ubicaciones = ref([])

const codProducto = computed(() => {
  /*if (!props.idCategoria) return 'PRO_'
  if (!form.id_ubicacion || !consecutivo.value) {
    return `PRO_${props.idCategoria}_`
  }
  return `PRO_${props.idCategoria}_${form.id_ubicacion}_${consecutivo.value}`*/
  if (!props.idCategoria) return 'PRO_'
  if (!form.id_ubicacion) return `PRO_${props.idCategoria}_`
  return `PRO_${props.idCategoria}_${form.id_ubicacion}_`
})

// Cargar consecutivo y ubicaciones al abrir el modal
watch(() => props.visible, async (nuevoValor) => {
  if (nuevoValor) {
    // Resetear formulario
    form.producto = ''
    form.unidad = ''
    form.id_ubicacion = null

    // Validar que haya categoría
    if (!props.idCategoria) {
      alert('Debe seleccionar una categoría antes de crear un producto')
      emit('cerrar')
      return
    }

    // Cargar ubicaciones
    try {
      const resUbi = await apiPost('listar_items.php', { tabla: 'tbl_ubicaciones' })
      if (resUbi && resUbi.status === 'success') {
        ubicaciones.value = resUbi.items || []
      } else {
        console.error('Error en listar_items.php:', resUbi)
      }
    } catch (err) {
      console.error('Error al cargar ubicaciones del modal:', err)
    }
  }
})

const crearUbicacion = async (nombre) => {
  try {
    const data = await apiPost('agregar_item.php', {
      tabla: 'tbl_ubicaciones',
      nombre
    })
    if (data && data.status === 'success') {
      const nueva = { valor: data.data.id, texto: nombre }
      ubicaciones.value.push(nueva)
      form.id_ubicacion = data.data.id
      emit('ubicacion-creada', nueva)
    }
  } catch (err) {
    console.error('Error al crear ubicación:', err)
  }
}

const guardar = async () => {
  if (!form.producto.trim()) {
    alert('El nombre del producto es requerido')
    return
  }
  if (!form.unidad.trim()) {
    alert('La unidad es requerida')
    return
  }
  if (!form.id_ubicacion) {
    alert('Debe seleccionar una ubicación')
    return
  }

  try {
    const data = await apiPost('agregar_producto.php', {
      producto: form.producto.toUpperCase(),
      id_categoria: props.idCategoria,
      unidad: form.unidad.toUpperCase(),
      id_ubicacion: form.id_ubicacion
    })

    if (data && data.status === 'success') {
      emit('producto-creado', {
        valor: data.data.id,
        texto: form.producto.toUpperCase(),
        unidad: form.unidad.toUpperCase(),
        //codigo: codProducto.value,
        codigo_producto: data.data.codigo_producto,
        id_ubicacion: form.id_ubicacion
      })
      cerrar()
    } else {
      alert(data?.mensaje || 'Error al crear el producto')
    }
  } catch (err) {
    console.error('Error al crear producto:', err)
    alert('Error al crear el producto')
  }
}

const cerrar = () => {
  emit('cerrar')
}
</script>

<template>
  <div v-if="visible" class="modal-overlay" @click.self="cerrar">
    <div class="modal">
      <div class="modal-header">
        <h2>NUEVO PRODUCTO</h2>
      </div>

      <div class="modal-body">
        <div class="grid-form">
          <!-- Fila 1 -->
          <div class="celda">
            <label>Producto:</label>
            <input type="text" v-model="form.producto" class="input-text" placeholder="Nombre del producto">
          </div>
          <div class="celda">
            <label>Id Categoría:</label>
            <input type="text" :value="idCategoria" class="input-text readonly" readonly>
          </div>
          <div class="celda">
            <label>Consecutivo:</label>
            <!--<input type="text" :value="consecutivo" class="input-text readonly" readonly>-->
            <input type="text" value="Se asigna al guardar" class="input-text readonly" readonly>
          </div>

          <!-- Fila 2 -->
          <div class="celda">
            <label>Cod Producto:</label>
            <input type="text" :value="codProducto" class="input-text readonly" readonly>
          </div>
          <div class="celda">
            <label>Unidad:</label>
            <input type="text" v-model="form.unidad" class="input-text" placeholder="Ej: Kg, Litro">
          </div>
          <div class="celda">
            <label>Ubicación:</label>
            <!-- <select v-model="form.id_ubicacion" class="input-select">
              <option value="">Seleccione...</option>
              <option v-for="u in ubicaciones" :key="u.valor" :value="u.valor">{{ u.texto }}</option>
            </select> -->
            <SelectPersonalizado
              v-model="form.id_ubicacion"
              :opciones="ubicaciones"
              placeholder="Buscar o crear ubicación..."
              @crear="crearUbicacion"
            />
          </div>
        </div>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn-guardar" @click="guardar">Guardar</button>
        <button type="button" class="btn-cancelar" @click="cerrar">Cancelar</button>
      </div>
    </div>
  </div>
</template>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
}

.modal {
  background: white;
  border-radius: 12px;
  width: 90%;
  max-width: 700px;
  /*overflow: hidden;*/
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
}

.modal-header {
  background: #fdebd0;
  padding: 18px 25px;
  border-bottom: 2px solid #f0c27a;
}

.modal-header h2 {
  margin: 0;
  font-size: 18px;
  font-weight: 700;
  color: #333;
}

.modal-body {
  padding: 25px;
}

.grid-form {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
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

.input-text,
.input-select {
  padding: 10px 12px;
  border: 2px solid #ccc;
  border-radius: 8px;
  font-size: 14px;
  background: white;
  width: 100%;
  box-sizing: border-box;
  transition: border-color 0.2s;
}

.input-text:focus,
.input-select:focus {
  outline: none;
  border-color: #2d5016;
}

.input-text.readonly {
  background: #e0e0e0;
  color: #555;
  cursor: not-allowed;
}

.modal-footer {
  padding: 15px 25px;
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  border-top: 1px solid #e0e0e0;
}

.btn-guardar {
  padding: 10px 28px;
  background: #1a5276;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
  transition: background 0.2s;
}

.btn-guardar:hover {
  background: #154360;
}

.btn-cancelar {
  padding: 10px 28px;
  background: #f5b800;
  color: #333;
  border: none;
  border-radius: 8px;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
  transition: background 0.2s;
}

.btn-cancelar:hover {
  background: #e0a800;
}

@media (max-width: 768px) {
  .grid-form {
    grid-template-columns: 1fr !important;
  }
}
</style>