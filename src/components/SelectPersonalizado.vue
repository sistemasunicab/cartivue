<script setup>
    import { ref, computed, watch } from 'vue'

    const props = defineProps({
        modelValue: [String, Number],
        opciones: {
            type: Array,
            required: true
        },
        label: String,
        placeholder: {
            type: String,
            default: 'Buscar o crear...'
        },
        creatable: {
            type: Boolean,
            default: true  // ← AQUÍ está. Por defecto true (permite crear)
        },
        disabled: {
            type: Boolean,
            default: false
        }
    })

    const emit = defineEmits(['update:modelValue', 'crear'])

    const busqueda = ref('')
    const estaAbierto = ref(false)
    const textoSeleccionado = ref('') // Guarda el texto de la opción seleccionada

    //QUÉ PASA CUANDO SE SELECCIONA UNA OPCIÓN
    //const seleccionar = (valor) => { ... MAS ABAJO
    //1. seleccionar(0) se ejecuta → pone textoSeleccionado = 'NA' y busqueda = 'NA'
    //2. El emit('update:modelValue', 0) hace que el padre actualice form.id_madre = 0
    //3. El padre le devuelve 0 al prop modelValue → se dispara el watch. 
    //watch(() => props.modelValue, (nuevoValor) => { ... SIGUIENTE
    
    // Sincronizar búsqueda con el valor seleccionado
    watch(() => props.modelValue, (nuevoValor) => {
        //if (nuevoValor) {
        if (nuevoValor !== null && nuevoValor !== undefined && nuevoValor !== '') {
            const opcion = props.opciones.find(o => o.valor === nuevoValor)
            if (opcion) {
            textoSeleccionado.value = opcion.texto
            busqueda.value = opcion.texto
            }
        } else {
            textoSeleccionado.value = ''
            busqueda.value = ''
        }
    }, { immediate: true })

    // Si cambian las opciones (después de crear una nueva), actualizar el texto
    watch(() => props.opciones, () => {
        //if (props.modelValue) {
        if (props.modelValue !== null && props.modelValue !== undefined && props.modelValue !== '') {
            const opcion = props.opciones.find(o => o.valor === props.modelValue)
            if (opcion && opcion.texto !== textoSeleccionado.value) {
            textoSeleccionado.value = opcion.texto
            busqueda.value = opcion.texto
            }
        }
    }, { deep: true })

    const opcionesFiltradas = computed(() => {
        if (!busqueda.value || busqueda.value.toLowerCase() === textoSeleccionado.value.toLowerCase()) {
            return props.opciones
        }
        const texto = busqueda.value.toLowerCase()
        return props.opciones.filter(o => o.texto.toLowerCase().includes(texto))
    })

    const abrir = () => {
        //estaAbierto.value = true
        if (!props.disabled) {
            estaAbierto.value = true
        }
    }

    const cerrar = () => {
        setTimeout(() => {
            estaAbierto.value = false
            // Restaurar el texto seleccionado si el usuario no eligió nada nuevo
            //if (props.modelValue && textoSeleccionado.value) {
            if (props.modelValue !== null && props.modelValue !== undefined && props.modelValue !== '' && textoSeleccionado.value) {
                busqueda.value = textoSeleccionado.value
            }
        }, 200)
    }

    const onInput = () => {
        estaAbierto.value = true
    }

    const seleccionar = (valor) => {
        //Esto le avisa al padre que el componente cambió
        //y le envía el nuevo valor que el padre actualiza
        //a través de la directiva v-model
        emit('update:modelValue', valor)
        const opcion = props.opciones.find(o => o.valor === valor)
        if (opcion) {
            textoSeleccionado.value = opcion.texto
            busqueda.value = opcion.texto
        }
        estaAbierto.value = false
    }

    const seleccionarOCrear = () => {
        if (opcionesFiltradas.value.length === 1) {
            seleccionar(opcionesFiltradas.value[0].valor)
        } else if (busqueda.value.trim()) {
            crearNuevo()
        }
    }

    const crearNuevo = () => {
        if (busqueda.value.trim()) {
            emit('crear', busqueda.value.trim().toUpperCase())
            estaAbierto.value = false
        }
    }

    const limpiar = () => {
        emit('update:modelValue', null)
        textoSeleccionado.value = ''
        busqueda.value = ''
    }
</script>

<template>
  <div class="select-creatable">
    <label v-if="label" class="select-label">{{ label }}</label>
    
    <div class="select-wrapper" :class="{ abierto: estaAbierto }">
      <input
        v-model="busqueda"
        type="text"
        class="select-input"
        :placeholder="placeholder"
        @focus="abrir"
        @input="onInput"
        @blur="cerrar"
        @keydown.enter.prevent="seleccionarOCrear"
        @keydown.escape="cerrar"
      >
      
      <!-- <button v-if="modelValue" type="button" class="btn-limpiar" @click="limpiar">×</button> -->
      <button v-if="modelValue !== null && modelValue !== undefined && modelValue !== ''" type="button" class="btn-limpiar" @click="limpiar">×</button>
      
      <ul v-if="estaAbierto && opcionesFiltradas.length > 0" class="dropdown">
        <li
          v-for="opcion in opcionesFiltradas"
          :key="opcion.valor"
          class="dropdown-item"
          :class="{ seleccionado: opcion.valor === modelValue }"
          @mousedown.prevent="seleccionar(opcion.valor)"
        >
          {{ opcion.texto }}
        </li>
      </ul>
      
      <div v-if="creatable && estaAbierto && opcionesFiltradas.length === 0 && busqueda" class="dropdown-empty">
        <button type="button" class="btn-crear" @mousedown.prevent="crearNuevo">
          + Crear "{{ busqueda }}"
        </button>
      </div>
    </div>
  </div>
</template>

<style scoped>
    .select-creatable {
        /* margin-bottom: 20px; */
    }

    .select-label {
        display: block;
        color: #333;
        font-weight: 600;
        margin-bottom: 8px;
        font-size: 14px;
    }

    .select-wrapper {
        position: relative;
    }

    .select-input {
        width: 100%;
        padding: 12px 40px 12px 15px;
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        font-size: 15px;
        transition: border-color 0.2s;
        box-sizing: border-box;
    }

    .select-input:focus {
        outline: none;
        border-color: #2d5016;
    }

    .btn-limpiar {
        position: absolute;
        right: 10px;
        top: 50%;
        transform: translateY(-50%);
        background: none;
        border: none;
        font-size: 20px;
        color: #999;
        cursor: pointer;
        padding: 0 5px;
    }

    .btn-limpiar:hover {
        color: #333;
    }

    .dropdown {
        position: absolute;
        top: 100%;
        left: 0;
        right: 0;
        background: white;
        border: 2px solid #2d5016;
        border-top: none;
        border-radius: 0 0 8px 8px;
        max-height: 200px;
        overflow-y: auto;
        z-index: 100;
        margin: 0;
        padding: 0;
        list-style: none;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    .dropdown-item {
        padding: 2px 10px;
        cursor: pointer;
        transition: background 0.2s;
        font-size: 14px;
    }

    .dropdown-item:hover {
        background: #f5f5f5;
    }

    .dropdown-item.seleccionado {
        background: #2d5016;
        color: white;
    }

    .dropdown-empty {
        position: absolute;
        top: 100%;
        left: 0;
        right: 0;
        background: white;
        border: 2px solid #2d5016;
        border-top: none;
        border-radius: 0 0 8px 8px;
        padding: 10px;
        z-index: 100;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    .btn-crear {
        width: 100%;
        padding: 10px;
        background: #31543C;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 14px;
        font-weight: 600;
    }

    .btn-crear:hover {
        background: #1e3a0f;
    }
</style>