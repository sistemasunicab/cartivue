<script setup>
    import { ref, reactive, computed, onMounted } from 'vue'
    import TablaInventario from './TablaInventario.vue'

    const props = defineProps({
        usuarioNombre: String
    })

    defineEmits(['guardar', 'nuevo-producto'])

    // Datos de ejemplo (después vendrán de la BD)
    const proveedores = ref([])
    const formasPago = ref([])
    const productos = ref([])
    const categorias = ref([])
    const ubicaciones = ref([])

    const form = reactive({
        tipo: 'entrada',
        fecha: new Date().toISOString().split('T')[0],
        factura: '',
        id_proveedor: '',
        id_forma_pago: '',
        id_producto: '',
        id_categoria: '',
        cantidad: 1,
        precio: 0,
        id_ubicacion: '',
        observaciones: ''
    })

    const registros = ref([])

    const unidadSeleccionada = computed(() => {
        const p = productos.value.find(x => x.id === form.id_producto)
        return p ? p.unidad : ''
    })

    const codigoProducto = computed(() => {
        const p = productos.value.find(x => x.id === form.id_producto)
        return p ? p.codigo : ''
    })

    const onProductoChange = () => {
        const p = productos.value.find(x => x.id === form.id_producto)
        if (p) {
            form.id_categoria = p.id_categoria || ''
            form.precio = p.precio || 0
        }
    }

    const agregarRegistro = () => {
        if (!form.id_producto) {
            alert('Debe seleccionar un producto')
            return
        }
        if (!form.cantidad || form.cantidad <= 0) {
            alert('La cantidad debe ser mayor a cero')
            return
        }

        const producto = productos.value.find(p => p.id === form.id_producto)
        
        // Si es salida, la cantidad va negativa
        const cantidadFinal = form.tipo === 'salida' ? -Math.abs(form.cantidad) : form.cantidad

        registros.value.push({
            id_producto: form.id_producto,
            producto: producto ? producto.nombre : '',
            usuario: props.usuarioNombre,
            cantidad: cantidadFinal,
            precio: form.precio,
            fecha: form.fecha,
            observaciones: form.observaciones
        })

        // Limpiar campos del producto
        form.id_producto = ''
        form.id_categoria = ''
        form.cantidad = 1
        form.precio = 0
        form.observaciones = ''
    }

    const eliminarRegistro = (index) => {
        registros.value.splice(index, 1)
    }

    onMounted(() => {
        // Aquí se cargarían los datos desde la BD
        // Por ahora datos de ejemplo para visualizar
        productos.value = [
            { id: 1, nombre: 'Vaca Holstein', unidad: 'Cabeza', codigo: 'VH001', precio: 3500000, id_categoria: 1 },
            { id: 2, nombre: 'Toro Brahman', unidad: 'Cabeza', codigo: 'TB002', precio: 4200000, id_categoria: 1 }
        ]
        categorias.value = [
            { id: 1, nombre: 'Ganado vacuno' },
            { id: 2, nombre: 'Ganado porcino' }
        ]
        proveedores.value = [
            { id: 1, nombre: 'Hacienda La Esperanza' },
            { id: 2, nombre: 'Finca El Paraíso' }
        ]
        formasPago.value = [
            { id: 1, nombre: 'Contado' },
            { id: 2, nombre: 'Crédito 30 días' }
        ]
        ubicaciones.value = [
            { id: 1, nombre: 'Potrero Norte' },
            { id: 2, nombre: 'Corral Central' }
        ]
    })
</script>

<template>
  <div class="formulario-inventario">
    <!-- Sección beige: 3 columnas x 2 filas -->
    <div class="seccion seccion-general">
      <div class="grid-beige">
        <!-- Fila 1 -->
        <div class="celda">
          <div class="campo-radio">
            <label class="radio-label">
              <input type="radio" v-model="form.tipo" value="entrada">
              <span class="radio-custom"></span>
              Entrada
            </label>
            <label class="radio-label">
              <input type="radio" v-model="form.tipo" value="salida">
              <span class="radio-custom"></span>
              Salida
            </label>
          </div>
        </div>
        <div class="celda">
          <label>Fecha:</label>
          <input type="date" v-model="form.fecha" class="input-text">
        </div>
        <div class="celda">
          <label>Usuario:</label>
          <input type="text" :value="usuarioNombre" class="input-text readonly" readonly>
        </div>

        <!-- Fila 2 -->
        <div class="celda">
          <label>Factura:</label>
          <input type="text" v-model="form.factura" class="input-text">
        </div>
        <div class="celda">
          <label>Proveedor:</label>
          <select v-model="form.id_proveedor" class="input-select">
            <option value="">Seleccione...</option>
            <option v-for="p in proveedores" :key="p.id" :value="p.id">{{ p.nombre }}</option>
          </select>
        </div>
        <div class="celda">
          <label>Forma Pago:</label>
          <select v-model="form.id_forma_pago" class="input-select">
            <option value="">Seleccione...</option>
            <option v-for="f in formasPago" :key="f.id" :value="f.id">{{ f.nombre }}</option>
          </select>
        </div>
      </div>
    </div>

    <!-- Sección verde: 3 columnas x 3 filas -->
    <div class="seccion seccion-producto">
      <div class="grid-verde">
        <!-- Fila 1 -->
        <div class="celda">
          <label>Producto:</label>
          <select v-model="form.id_producto" class="input-select" @change="onProductoChange">
            <option value="">Seleccione...</option>
            <option v-for="p in productos" :key="p.id" :value="p.id">{{ p.nombre }}</option>
          </select>
        </div>
        <div class="celda">
          <button type="button" class="btn-nuevo-producto" @click="$emit('nuevo-producto')">
            Nuevo producto
          </button>
        </div>
        <div class="celda">
          <label>Cantidad:</label>
          <input type="number" v-model.number="form.cantidad" class="input-text" min="1">
        </div>

        <!-- Fila 2 -->
        <div class="celda">
          <label>Categoría:</label>
          <select v-model="form.id_categoria" class="input-select readonly" readonly>
            <option value="">Seleccione...</option>
            <option v-for="c in categorias" :key="c.id" :value="c.id">{{ c.nombre }}</option>
          </select>
        </div>
        <div class="celda">
          <label>Unidad:</label>
          <input type="text" :value="unidadSeleccionada" class="input-text readonly" readonly>
        </div>
        <div class="celda">
          <label>Ubicación:</label>
          <select v-model="form.id_ubicacion" class="input-select">
            <option value="">Seleccione...</option>
            <option v-for="u in ubicaciones" :key="u.id" :value="u.id">{{ u.nombre }}</option>
          </select>
        </div>

        <!-- Fila 3 -->
        <div class="celda">
          <label>Precio:</label>
          <input type="number" v-model.number="form.precio" class="input-text" min="0">
        </div>
        <div class="celda">
          <label>Cod Producto:</label>
          <input type="text" :value="codigoProducto" class="input-text readonly" readonly>
        </div>
        <div class="celda vacia"></div>
      </div>
    </div>

    <!-- Observaciones y botón agregar -->
    <div class="fila-observaciones">
      <label class="label-obs">Observaciones:</label>
      <input type="text" v-model="form.observaciones" class="input-observaciones">
      <button type="button" class="btn-agregar" @click="agregarRegistro" title="Agregar">
        <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
          <line x1="12" y1="5" x2="12" y2="19"></line>
          <line x1="5" y1="12" x2="19" y2="12"></line>
        </svg>
      </button>
    </div>

    <!-- Tabla -->
    <TablaInventario 
      :registros="registros" 
      @eliminar="eliminarRegistro" 
    />

    <!-- Botón Guardar -->
    <div class="fila-guardar">
      <button type="button" class="btn-guardar" @click="$emit('guardar', registros)">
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

/* GRID BEIGE: 3 columnas x 2 filas */
.grid-beige {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  grid-template-rows: auto auto;
  gap: 20px 25px;
  align-items: end;
}

/* GRID VERDE: 3 columnas x 3 filas */
.grid-verde {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  grid-template-rows: auto auto auto;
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

.celda.vacia {
  visibility: hidden;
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
}

.btn-nuevo-producto:hover {
  background: #d0d0d0;
}

.fila-observaciones {
  display: flex;
  align-items: center;
  gap: 15px;
}

.label-obs {
  font-weight: 600;
  color: #333;
  font-size: 16px;
  white-space: nowrap;
}

.input-observaciones {
  flex: 1;
  padding: 10px 12px;
  border: 2px solid #ccc;
  border-radius: 8px;
  font-size: 14px;
}

.input-observaciones:focus {
  outline: none;
  border-color: #2d5016;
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

@media (max-width: 900px) {
  .grid-beige,
  .grid-verde {
    grid-template-columns: 1fr 1fr;
  }
}

@media (max-width: 600px) {
  .grid-beige,
  .grid-verde {
    grid-template-columns: 1fr;
  }
  
  .seccion {
    padding: 15px;
  }
  
  .fila-observaciones {
    flex-wrap: wrap;
  }
  
  .input-observaciones {
    flex: 1 1 100%;
    order: 3;
  }
}
</style>