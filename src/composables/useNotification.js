import { ref, readonly } from 'vue'

const notifications = ref([])
let idCounter = 0

export function useNotification() {
  const show = (message, type = 'info', duration = 10000) => {
    const id = ++idCounter
    notifications.value.push({ id, message, type })
    
    if (duration > 0) {
      setTimeout(() => {
        remove(id)
      }, duration)
    }
    
    return id
  }

  const success = (message, duration) => show(message, 'success', duration)
  const error = (message, duration) => show(message, 'error', duration)
  const warning = (message, duration) => show(message, 'warning', duration)
  const info = (message, duration) => show(message, 'info', duration)

  const remove = (id) => {
    const index = notifications.value.findIndex(n => n.id === id)
    if (index > -1) notifications.value.splice(index, 1)
  }

  return {
    notifications: readonly(notifications),
    show,
    success,
    error,
    warning,
    info,
    remove
  }
}