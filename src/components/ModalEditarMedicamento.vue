<script setup>
import { reactive, watch } from 'vue'
import { useNotification } from '../composables/useNotification'

const props = defineProps({
  visible: Boolean,
  registro: {
    type: Object,
    default: null
  }
})

const emit = defineEmits(['cerrar', 'guardar'])
const { warning } = useNotification()

const form = reactive({
  //fecha: '',
  fecha_vacunacion: '',
  vacuna: '',
  fecha_desparacitacion: '',
  parasito: '',
  fecha_vitaminas: '',
  vitamina: '',
  observaciones: ''
})

// Al abrir el modal, cargar los datos del registro
watch(() => props.visible, (abierto) => {
  if (abierto && props.registro) {
    form.fecha = props.registro.fecha || ''
    form.fecha_vacunacion = props.registro.fecha_vacunacion || ''
    form.vacuna = props.registro.vacuna || ''
    form.fecha_desparacitacion = props.registro.fecha_desparacitacion || ''
    form.parasito = props.registro.parasito || ''
    form.fecha_vitaminas = props.registro.fecha_vitaminas || ''
    form.vitamina = props.registro.vitamina || ''
    form.observaciones = props.registro.observaciones || ''
  }
})

const validarFecha = (valor, nombreCampo, valorAsociado, nombreCampoAsociado) => {
  if (valor === '') return true
  const regex = /^\d{4}-\d{2}-\d{2}$/
  if (!regex.test(valor)) {
    warning(`${nombreCampo} debe tener el formato aaaa-mm-dd`)
    return false
  }
  const [anio, mes, dia] = valor.split('-').map(Number)
  const fechaObj = new Date(anio, mes - 1, dia)
  if (
    fechaObj.getFullYear() !== anio ||
    fechaObj.getMonth() !== mes - 1 ||
    fechaObj.getDate() !== dia
  ) {
    warning(`${nombreCampo} no es una fecha válida`)
    return false
  }
  if (anio < 1900 || anio > 2100) {
    warning(`El año de ${nombreCampo} debe estar entre 1900 y 2100`)
    return false
  }

  if (!valorAsociado || valorAsociado == '') {
    warning(`Debe ingresar ${nombreCampoAsociado}`)
    return false
  }
  return true
}

const guardar = () => {
  if (!form.fecha) {
    warning('Debe ingresar la fecha del registro')
    return
  }
  if (!validarFecha(form.fecha_vacunacion, 'Fecha Vacunación', form.vacuna, 'Vacuna')) return
  if (!validarFecha(form.fecha_desparacitacion, 'Fecha Desparacitación', form.fecha_desparacitacion, 'Parásito')) return
  if (!validarFecha(form.fecha_vitaminas, 'Fecha Vitaminas', form.fecha_vitaminas, 'Vitamina')) return

  emit('guardar', {
    id: props.registro.id,
    //fecha: form.fecha,
    fecha_vacunacion: form.fecha_vacunacion || '',
    vacuna: form.vacuna.trim(),
    fecha_desparacitacion: form.fecha_desparacitacion || '',
    parasito: form.parasito.trim(),
    fecha_vitaminas: form.fecha_vitaminas || '',
    vitamina: form.vitamina.trim(),
    observaciones: form.observaciones.trim()
  })
}
</script>

<template>
  <div v-if="visible" class="modal-overlay" @click.self="$emit('cerrar')">
    <div class="modal-caja">
      <div class="modal-header">
        <h3>Editar medicamento</h3>
        <button class="btn-cerrar" @click="$emit('cerrar')">×</button>
      </div>

      <div class="modal-info">
        <span class="info-animal">{{ registro?.animal }}</span>
      </div>

      <div class="modal-body">
        <div class="grid-campos">
          <!-- <div class="campo">
            <label>Fecha:</label>
            <input type="date" v-model="form.fecha" class="input-campo">
          </div> -->
          <div class="campo">
            <label>Fecha Vacunación:</label>
            <input type="text" v-model="form.fecha_vacunacion" class="input-campo">
          </div>
          <div class="campo">
            <label>Vacuna:</label>
            <input type="text" v-model="form.vacuna" class="input-campo">
          </div>
          <div class="campo">
            <label>Fecha Desparacitación:</label>
            <input type="text" v-model="form.fecha_desparacitacion" class="input-campo">
          </div>
          <div class="campo">
            <label>Parásito:</label>
            <input type="text" v-model="form.parasito" class="input-campo">
          </div>
          <div class="campo">
            <label>Fecha Vitaminas:</label>
            <input type="text" v-model="form.fecha_vitaminas" class="input-campo">
          </div>
          <div class="campo">
            <label>Vitamina:</label>
            <input type="text" v-model="form.vitamina" class="input-campo">
          </div>
          <div class="campo campo-ancha">
            <label>Observaciones:</label>
            <input type="text" v-model="form.observaciones" class="input-campo">
          </div>
        </div>
      </div>

      <div class="modal-footer">
        <button class="btn-cancelar" @click="$emit('cerrar')">Cancelar</button>
        <button class="btn-guardar" @click="guardar">Guardar cambios</button>
      </div>
    </div>
  </div>
</template>

<style scoped>
.modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.55);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
}

.modal-caja {
  background: white;
  border-radius: 14px;
  width: 90%;
  max-width: 640px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 24px;
  background: #31543C;
  color: white;
  border-radius: 14px 14px 0 0;
}

.modal-header h3 {
  margin: 0;
  font-size: 18px;
}

.btn-cerrar {
  background: none;
  border: none;
  color: white;
  font-size: 26px;
  cursor: pointer;
  line-height: 1;
}

.modal-info {
  padding: 12px 24px;
  background: #fdebd0;
  border-bottom: 1px solid #f0c27a;
}

.info-animal {
  font-weight: 600;
  color: #333;
  font-size: 14px;
}

.modal-body {
  padding: 20px 24px;
}

.grid-campos {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 16px 20px;
}

.campo {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.campo-ancha {
  grid-column: 1 / -1;
}

.campo label {
  font-weight: 600;
  color: #333;
  font-size: 13px;
}

.input-campo {
  padding: 10px 12px;
  border: 2px solid #ccc;
  border-radius: 8px;
  font-size: 14px;
  box-sizing: border-box;
  width: 100%;
}

.input-campo:focus {
  outline: none;
  border-color: #2d5016;
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  padding: 16px 24px;
  border-top: 1px solid #eee;
}

.btn-cancelar {
  padding: 10px 22px;
  background: #e0e0e0;
  color: #333;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
}

.btn-cancelar:hover {
  background: #d0d0d0;
}

.btn-guardar {
  padding: 10px 22px;
  background: #1a5276;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
}

.btn-guardar:hover {
  background: #154360;
}

@media (max-width: 600px) {
  .grid-campos {
    grid-template-columns: 1fr;
  }
}
</style>