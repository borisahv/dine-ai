import { h } from 'vue'
import { 
  Dialog as DialogRoot,
  DialogTrigger,
  DialogPortal,
  DialogClose,
  DialogOverlay,
  DialogContent,
  DialogTitle,
  DialogDescription
} from 'radix-vue'
import { cn } from '@/lib/utils'

const Dialog = DialogRoot

const DialogHeader = h('div', {
  class: cn('flex flex-col space-y-1.5 text-center sm:text-left'),
})

const DialogFooter = h('div', {
  class: cn('flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2'),
})

export {
  Dialog,
  DialogTrigger,
  DialogContent,
  DialogHeader,
  DialogFooter,
  DialogTitle,
  DialogDescription,
  DialogClose,
  DialogPortal,
  DialogOverlay,
} 