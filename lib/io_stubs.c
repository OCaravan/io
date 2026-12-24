#include <caml/alloc.h>
#include <caml/bigarray.h>
#include <caml/memory.h>
#include <string.h>

#if !defined(__i386__) && !defined(__x86_64__)
#error "Caravan_io requires x86 or x86-64"
#endif

CAMLprim value caravan_io_inb(value port)
{
    uint8_t data;
    __asm__ volatile("inb %1, %0" : "=a"(data) : "Nd"((uint16_t)Int_val(port)));
    return Val_int(data);
}

static inline void insb(uint16_t port, void *dst, size_t count)
{
    __asm__ volatile("cld; rep insb" : "+D"(dst), "+c"(count) : "d"(port) : "memory");
}

CAMLprim value caravan_io_insb(value port, value buf)
{
    insb(Int_val(port), Caml_ba_data_val(buf), Caml_ba_array_val(buf)->dim[0]);
    return Val_unit;
}

CAMLprim value caravan_io_insb_bytes(value port, value buf)
{
    insb(Int_val(port), Bytes_val(buf), caml_string_length(buf));
    return Val_unit;
}

CAMLprim value caravan_io_inw8(value port)
{
    uint16_t data;
    insb(Int_val(port), &data, sizeof data);
    return Val_int(data);
}

CAMLprim int32_t caravan_io_inl8(value port)
{
    int32_t data;
    insb(Int_val(port), &data, sizeof data);
    return data;
}

CAMLprim value caravan_io_inl8_bc(value port)
{
    CAMLparam1(port);
    CAMLreturn(caml_copy_int32(caravan_io_inl8(port)));
}

CAMLprim value caravan_io_skip(value n, value port)
{
    uint8_t scratch[256];
    intnat remaining = Long_val(n);
    while (remaining > 0) {
        size_t count = (size_t)remaining;
        if (count > sizeof scratch) count = sizeof scratch;
        insb(Int_val(port), scratch, count);
        remaining -= (intnat)count;
    }
    return Val_unit;
}

CAMLprim value caravan_io_outb(value port, value data)
{
    __asm__ volatile("outb %0, %1" : : "a"((uint8_t)Int_val(data)), "Nd"((uint16_t)Int_val(port)));
    return Val_unit;
}

CAMLprim value caravan_io_inw(value port)
{
    uint16_t data;
    __asm__ volatile("inw %1, %0" : "=a"(data) : "Nd"((uint16_t)Int_val(port)));
    return Val_int(data);
}

CAMLprim value caravan_io_outw(value port, value data)
{
    __asm__ volatile("outw %0, %1" : : "a"((uint16_t)Int_val(data)), "Nd"((uint16_t)Int_val(port)));
    return Val_unit;
}

CAMLprim int32_t caravan_io_inl(value port)
{
    int32_t data;
    __asm__ volatile("inl %1, %0" : "=a"(data) : "Nd"((uint16_t)Int_val(port)));
    return data;
}

CAMLprim value caravan_io_inl_bc(value port)
{
    CAMLparam1(port);
    CAMLreturn(caml_copy_int32(caravan_io_inl(port)));
}

CAMLprim value caravan_io_outl(value port, int32_t data)
{
    __asm__ volatile("outl %0, %1" : : "a"(data), "Nd"((uint16_t)Int_val(port)));
    return Val_unit;
}

CAMLprim value caravan_io_outl_bc(value port, value data)
{
    CAMLparam2(port, data);
    CAMLreturn(caravan_io_outl(port, Int32_val(data)));
}

CAMLprim value caravan_io_blit(value src, value dst, value len) {
    size_t n = Long_val(len);
    if (n > 0) memcpy(Bytes_val(dst), Caml_ba_data_val(src), n);
    return Val_unit;
}

CAMLprim int64_t caravan_io_bufaddr(value buf)
{
    return (int64_t)(uintptr_t)Caml_ba_data_val(buf);
}

CAMLprim value caravan_io_bufaddr_bc(value buf)
{
    CAMLparam1(buf);
    CAMLreturn(caml_copy_int64(caravan_io_bufaddr(buf)));
}
