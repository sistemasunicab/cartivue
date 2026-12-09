<script setup>
    const props = defineProps({
        visible: {
            type: Boolean,
            default: false
        },
        mensaje: {
            type: String,
            required: true
        }
    })

    const emit = defineEmits(['cerrar', 'aceptar'])

    const cancelar = () => emit('cerrar')
    const aceptar = () => emit('aceptar')
</script>

<template>
  <Teleport to="body">
    <Transition name="modal">
      <div v-if="visible" class="modal-overlay" @click.self="cancelar">
        <div class="modal-card">
          <h3 class="modal-titulo">Confirmación</h3>
          <p class="modal-mensaje">{{ mensaje }}</p>
          <div class="modal-botones">
            <button class="btn btn-aceptar" @click="aceptar">Aceptar</button>
            <button class="btn btn-cancelar" @click="cancelar">Cancelar</button>            
          </div>
        </div>
      </div>
    </Transition>
  </Teleport>
</template>

<style scoped>
    .modal-overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.5);
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 9999;
    }

    .modal-card {
        background: white;
        border-radius: 12px;
        padding: 30px;
        max-width: 400px;
        width: 90%;
        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
        text-align: center;
    }

    .modal-titulo {
        color: #2d5016;
        font-size: 1.2rem;
        margin-bottom: 15px;
    }

    .modal-mensaje {
        color: #333;
        font-size: 1rem;
        margin-bottom: 25px;
        line-height: 1.5;
    }

    .modal-botones {
        display: flex;
        gap: 12px;
        justify-content: center;
    }

    .btn {
        padding: 10px 24px;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        border: none;
        transition: background 0.2s;
    }

    .btn-cancelar {
        background: #f5d7a1;
        color: #333;
    }

    .btn-cancelar:hover {
        background: #d0d0d0;
    }

    .btn-aceptar {
        background: #31543C;
        color: white;
    }

    .btn-aceptar:hover {
        background: #5e876b;
    }

    /* Animaciones */
    .modal-enter-active,
    .modal-leave-active {
        transition: opacity 0.2s ease;
    }

    .modal-enter-from,
    .modal-leave-to {
        opacity: 0;
    }

    @media (max-width: 768px) {
        .modal-titulo {
            font-size: 1rem;
        }

        .modal-mensaje {
            font-size: 0.8rem;
            margin-bottom: 18px;
            line-height: 1.3;
        }
    }

    @media (min-width: 768px) and (max-width: 991px) {
        .modal-titulo {
            font-size: 1.1rem;
        }

        .modal-mensaje {
            font-size: 0.9rem;
            margin-bottom: 22px;
            line-height: 1.4;
        }
    }

    @media (min-width: 992px) and (max-width: 1399px) {

    }
</style>