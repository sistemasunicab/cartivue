<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { apiPost } from '../services/api'
import { useRoute } from 'vue-router'
import TablaInventario from './TablaInventario.vue'
import SelectPersonalizado from './SelectPersonalizado.vue'
import ModalNuevoProducto from './ModalNuevoProducto.vue'
import { useNotification } from '../composables/useNotification'

const props = defineProps({
  usuarioNombre: String,
  idUsuario: [String, Number]
})

const route = useRoute()
const idClase = route.meta.idClase
const modalAbierto = ref(false)
const { success, error, warning, info } = useNotification()

const abrirModalProducto = () => {
  if (!form.id_categoria) {
    warning('Debe seleccionar una categoría antes de crear un producto')
    return
  }
  modalAbierto.value = true
}

const onProductoCreado = (nuevoProducto) => {
  productos.value.push(nuevoProducto)
  form.id_producto = nuevoProducto.valor
  form.id_ubicacion = nuevoProducto.id_ubicacion || null
}

//defineEmits(['guardar', 'nuevo-producto'])
const emit = defineEmits(['guardar', 'nuevo-producto'])

const proveedores = ref([])
const formasPago = ref([])
const productos = ref([])
const categorias = ref([])
const ubicaciones = ref([])

const form = reactive({
  tipo: 'entrada',
  fecha: new Date().toISOString().split('T')[0],
  factura: '',
  id_proveedor: null,
  id_forma_pago: null,
  id_producto: '',
  id_categoria: null,
  cantidad: 1,
  precio: 0,
  id_ubicacion: null,
  observaciones: '',
  id_marca: 0,
  fecha_vencimiento: '',
  nombre: 'NA'
})

const registros = ref([])

const unidadSeleccionada = computed(() => {
  const p = productos.value.find(x => x.valor === form.id_producto)
  return p ? p.unidad : ''
})

const codigoProducto = computed(() => {
  const p = productos.value.find(x => x.valor === form.id_producto)
  return p ? p.codigo_producto : ''
})

// Función para cargar productos según categoría
const cargarProductos = async (idCategoria) => {
  try {
    if (!idCategoria) {
      productos.value = []
      return
    }
    const data = await apiPost('listar_items.php', {
      tabla: 'tbl_productos',
      idCategoria: idCategoria
    })
    if (data.status === 'success') {
      productos.value = data.items
    } else {
      productos.value = []
    }
  } catch (err) {
    console.error('Error al cargar productos:', err)
    productos.value = []
  }
}

// Watch: cuando cambie la categoría, recargar productos y limpiar selección
watch(() => form.id_categoria, async (nuevaCat) => {
  form.id_producto = null
  await cargarProductos(nuevaCat)
})
// Watch SIN async: usamos .then para evitar errores de update
/*watch(() => form.id_categoria, (nuevaCat) => {
  form.id_producto = null
  form.precio = 0
  cargarProductos(nuevaCat)
})*/

const onProductoChange = (idProducto) => {
  try {
    const p = productos.value.find(x => x.valor === idProducto)
    if (p) {
      form.id_ubicacion = p.id_ubicacion || null
      // Los campos computed (unidadSeleccionada, codigoProducto) se actualizan solos
      // porque leen del array productos.value
    } else {
      form.id_ubicacion = null
    }
  } catch (err) {
    console.error('Error en onProductoChange:', err)
  }
}

const agregarRegistro = () => {
  if (!form.tipo) {
    warning('Debe seleccionar el tipo de movimiento')
    return
  }
  if (!form.fecha) {
    warning('Debe ingresar la fecha')
    return
  }
  if (!form.factura?.trim()) {
    warning('Debe ingresar la factura')
    return
  }
  if (!form.id_proveedor) {
    warning('Debe seleccionar un proveedor o cliente')
    return
  }
  if (!form.id_forma_pago) {
    warning('Debe seleccionar una forma de pago')
    return
  }
  if (!form.id_categoria) {
    warning('Debe seleccionar una categoría')
    return
  }
  if (!form.id_producto) {
    warning('Debe seleccionar un producto')
    return
  }
  if (!form.id_ubicacion) {
    warning('Debe seleccionar una ubicación')
    return
  }
  if (!form.cantidad || form.cantidad <= 0) {
    warning('La cantidad debe ser mayor a cero')
    return
  }

  if (registros.value.length > 0) {
    const base = registros.value[0]
    const errores = []

    if (form.tipo !== base.tipo) errores.push('Tipo')
    if (form.fecha !== base.fecha) errores.push('Fecha')
    if (form.factura.trim() !== base.factura) errores.push('Factura')
    if (form.id_proveedor !== base.id_proveedor) errores.push('Proveedor')
    if (form.id_forma_pago !== base.id_forma_pago) errores.push('Forma de pago')

    if (errores.length > 0) {
      warning(
        'Todos los registros deben compartir el mismo encabezado.\n' +
        'Campos modificados: ' + errores.join(', ') + '.\n' +
        'Para cambiar el encabezado, elimine todos los registros primero.'
      )
      return
    }
  }

  const producto = productos.value.find(p => p.valor === form.id_producto)
  const categoria = categorias.value.find(c => c.valor === form.id_categoria)
  const ubicacion = ubicaciones.value.find(u => u.valor === form.id_ubicacion)
  const proveedor = proveedores.value.find(p => p.valor === form.id_proveedor)
  const formaPago = formasPago.value.find(f => f.valor === form.id_forma_pago)
  const marca = 'NA'
  const cantidadFinal = form.cantidad

  registros.value.push({
    // Encabezado
    tipo: form.tipo,
    fecha: form.fecha,
    id_usuario: props.idUsuario,
    usuario: props.usuarioNombre,
    factura: form.factura.trim(),
    id_proveedor: form.id_proveedor,
    proveedor: proveedor ? proveedor.texto : '',
    id_forma_pago: form.id_forma_pago,
    forma_pago: formaPago ? formaPago.texto : '',

    // Detalle
    id_producto: form.id_producto,
    producto: producto.texto,
    id_categoria: form.id_categoria,
    categoria: categoria ? categoria.texto : '',
    unidad: producto.unidad,
    codigo_producto: producto.codigo_producto,
    id_ubicacion: form.id_ubicacion,
    ubicacion: ubicacion ? ubicacion.texto : '',
    id_marca: form.id_marca,
    marca: marca,
    cantidad: cantidadFinal,
    precio: form.precio,
    observaciones: form.observaciones,
    nombre: form.nombre.toUpperCase()
  })
  //console.log(registros);

  form.id_producto = null
  form.cantidad = 1
  form.precio = 0
  form.observaciones = ''
  form.nombre = 'NA'
}

const eliminarRegistro = (index) => {
  registros.value.splice(index, 1)
}

// Funciones para crear nuevos elementos desde SelectPersonalizado
const crearProveedor = async (nombre) => {
  try {
    const data = await apiPost('agregar_item.php', {
      tabla: 'tbl_proveedores',
      nombre
    })
    if (data.status === 'success') {
      proveedores.value.push({ valor: data.data.id, texto: nombre })
      form.id_proveedor = data.data.id
    }
  } catch (err) {
    console.error('Error al crear proveedor:', err)
  }
}

const crearFormaPago = async (nombre) => {
  try {
    const data = await apiPost('agregar_item.php', {
      tabla: 'tbl_formas_pago',
      nombre
    })
    if (data.status === 'success') {
      formasPago.value.push({ valor: data.data.id, texto: nombre })
      form.id_forma_pago = data.data.id
    }
  } catch (err) {
    console.error('Error al crear forma de pago:', err)
  }
}

const crearCategoria = async (nombre) => {
  try {
    const data = await apiPost('agregar_item.php', {
      tabla: 'tbl_categorias',
      nombre,
      id_clase: idClase
    })
    if (data.status === 'success') {
      categorias.value.push({ valor: data.data.id, texto: nombre })
      form.id_categoria = data.data.id
    }
  } catch (err) {
    console.error('Error al crear categoría:', err)
  }
}

const crearUbicacion = async (nombre) => {
  try {
    const data = await apiPost('agregar_item.php', {
      tabla: 'tbl_ubicaciones',
      nombre
    })
    if (data.status === 'success') {
      ubicaciones.value.push({ valor: data.data.id, texto: nombre })
      form.id_ubicacion = data.data.id
    }
  } catch (err) {
    console.error('Error al crear ubicación:', err)
  }
}

//Esto viene del modal
const onUbicacionCreada = (nuevaUbicacion) => {
  const existe = ubicaciones.value.find(u => u.valor === nuevaUbicacion.valor)
  if (!existe) {
    ubicaciones.value.push(nuevaUbicacion)
  }
}

const validar = () => {
  if (!form.tipo) {
    warning('Debe seleccionar el tipo de movimiento (Entrada o Salida)')
    return
  }
  if (!form.fecha) {
    warning('Debe ingresar la fecha')
    return
  }
  if (!form.factura?.trim()) {
    warning('Debe ingresar el número de factura')
    return
  }
  if (!form.id_proveedor) {
    warning('Debe seleccionar un proveedor o cliente')
    return
  }
  if (!form.id_forma_pago) {
    warning('Debe seleccionar una forma de pago')
    return
  }

  if (!form.id_categoria) {
    warning('Debe seleccionar una categoría')
    return
  }
  if (!form.id_producto) {
    warning('Debe seleccionar un producto')
    return
  }
  if (!form.id_ubicacion) {
    warning('Debe seleccionar una ubicación')
    return
  }
  if (!form.cantidad || form.cantidad <= 0) {
    warning('La cantidad debe ser mayor a cero')
    return
  }
  if (form.precio < 0) {
    warning('El precio no puede ser negativo')
    return
  }
  if (form.codigo_producto < 0) {
    warning('El precio no puede ser negativo')
    return
  }

  return true
}

const guardarInventario = () => {
  // Primero valida. Si falla, se detiene.
  //if (!validar()) return

  // Si es válido, emite el evento
  emit('guardar', {
    tipo: form.tipo,
    fecha: form.fecha,
    id_usuario: props.idUsuario,
    factura: form.factura.trim(),
    id_proveedor: form.id_proveedor,
    id_forma_pago: form.id_forma_pago,
    registros: registros.value.map(r => ({
      id_producto: r.id_producto,
      id_usuario: r.id_usuario,
      cantidad: r.cantidad,
      precio: r.precio,
      observaciones: r.observaciones || '',
      nombre: r.nombre || ''
    }))
  })
}

onMounted(async () => {
  try {
    const [resProv, resFormas, resCat, resUbi] = await Promise.all([
      apiPost('listar_items.php', { tabla: 'tbl_proveedores' }),
      apiPost('listar_items.php', { tabla: 'tbl_formas_pago' }),
      apiPost('listar_items.php', { tabla: 'tbl_categorias', idClase: idClase }),
      apiPost('listar_items.php', { tabla: 'tbl_ubicaciones' })
    ])

    if (resProv.status === 'success') proveedores.value = resProv.items || []
    if (resFormas.status === 'success') formasPago.value = resFormas.items || []
    if (resCat.status === 'success') categorias.value = resCat.items || []
    if (resUbi.status === 'success') ubicaciones.value = resUbi.items || []

    // productos.value = [
    //   { id: 1, nombre: 'Vaca Holstein', unidad: 'Cabeza', codigo: 'VH001', precio: 3500000, id_categoria: 1 },
    //   { id: 2, nombre: 'Toro Brahman', unidad: 'Cabeza', codigo: 'TB002', precio: 4200000, id_categoria: 1 }
    // ]
    // categorias.value = [
    //   { valor: 1, texto: 'Ganado vacuno' },
    //   { valor: 2, texto: 'Ganado porcino' }
    // ]
    // proveedores.value = [
    //   { valor: 1, texto: 'Hacienda La Esperanza' },
    //   { valor: 2, texto: 'Finca El Paraíso' }
    // ]
    // formasPago.value = [
    //   { valor: 1, texto: 'Contado' },
    //   { valor: 2, texto: 'Crédito 30 días' }
    // ]
    // ubicaciones.value = [
    //   { valor: 1, texto: 'Potrero Norte' },
    //   { valor: 2, texto: 'Corral Central' }
    // ]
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
        <div class="celda">
          <label>Factura:</label>
          <input type="text" v-model="form.factura" class="input-text">
        </div>
        <div class="celda">
          <label>Proveedor / Cliente:</label>
          <SelectPersonalizado
            v-model="form.id_proveedor"
            :opciones="proveedores"
            placeholder="Buscar o crear proveedor..."
            @crear="crearProveedor"
          />
        </div>
        <div class="celda">
          <label>Forma Pago:</label>
          <SelectPersonalizado
            v-model="form.id_forma_pago"
            :opciones="formasPago"
            placeholder="Buscar o crear forma de pago..."
            @crear="crearFormaPago"
          />
        </div>
      </div>
    </div>

    <!-- Sección verde: Datos del producto -->
    <div class="seccion seccion-producto">
      <div class="grid-form">
        <div class="celda">
          <label>Producto:</label>
          <!-- <select v-model="form.id_producto" class="input-select" @change="onProductoChange">
            <option value="">Seleccione...</option>
            <option v-for="p in productos" :key="p.id" :value="p.id">{{ p.nombre }}</option>
          </select> -->
          <SelectPersonalizado
            v-model="form.id_producto"
            :opciones="productos"
            :placeholder="form.id_categoria ? 'Buscar producto...' : 'Seleccione categoría primero'"
            :disabled="!form.id_categoria"
            :creatable="false"
            @update:model-value="onProductoChange"
          />
        </div>
        <div class="celda">
          <button type="button" class="btn-nuevo-producto" @click="abrirModalProducto">
            Nuevo producto
          </button>
        </div>
        <div class="celda">
          <label>Cantidad:</label>
          <input type="number" v-model.number="form.cantidad" class="input-text" min="1">
        </div>
        <div class="celda">
          <label>Categoría:</label>
          <SelectPersonalizado
            v-model="form.id_categoria"
            :opciones="categorias"
            placeholder="Buscar o crear categoría..."
            @crear="crearCategoria"
          />
        </div>
        <div class="celda">
          <label>Unidad:</label>
          <input type="text" :value="unidadSeleccionada" class="input-text readonly" readonly>
        </div>
        <div class="celda">
          <label>Ubicación:</label>
          <SelectPersonalizado
            v-model="form.id_ubicacion"
            :opciones="ubicaciones"
            placeholder="Buscar o crear ubicación..."
            @crear="crearUbicacion"
          />
        </div>
        <div class="celda">
          <label>Precio:</label>
          <input type="number" v-model.number="form.precio" class="input-text" min="0">
        </div>
        <div class="celda">
          <label>Cod Producto:</label>
          <input type="text" :value="codigoProducto" class="input-text readonly" readonly>
        </div>
        <div class="celda">
          <label>Nombre:</label>
          <input type="text" v-model="form.nombre" class="input-text">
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
    <TablaInventario 
      :registros="registros" 
      @eliminar="eliminarRegistro" 
    />

    <!-- Botón Guardar -->
    <div class="fila-guardar">
      <button type="button" class="btn-guardar"  @click="guardarInventario">
        Guardar
      </button>
    </div>

    <ModalNuevoProducto
      :visible="modalAbierto"
      :id-categoria="form.id_categoria"
      @cerrar="modalAbierto = false"
      @producto-creado="onProductoCreado"
      @ubicacion-creada="onUbicacionCreada"
    />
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