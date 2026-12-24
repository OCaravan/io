(** This module provides primitives to interact with I/O ports *)

(** Read one byte from the given port *)
external inb : int -> char = "caravan_io_inb" [@@noalloc]

(** Fill a buffer by successively reading one byte from the given port *)
external insb : int -> Buffer.t -> unit = "caravan_io_insb" [@@noalloc]

(** Fill bytes by successively reading one byte from the given port *)
external insb_bytes : int -> bytes -> unit = "caravan_io_insb_bytes" [@@noalloc]

(** Write one byte into the given port *)
external outb : int -> char -> unit = "caravan_io_outb" [@@noalloc]

(** Read two bytes from the given port (native) *)
external inw : int -> int = "caravan_io_inw" [@@noalloc]

(** Read two bytes from the given port byte by byte (native) *)
external inw8 : int -> int = "caravan_io_inw8" [@@noalloc]

(** Read two bytes from the given port (big-endian) *)
val inw_be : int -> int

(** Read two bytes from the given port (little-endian) *)
val inw_le : int -> int

(** Write two bytes into the given port (native) *)
external outw : int -> int -> unit = "caravan_io_outw" [@@noalloc]

(** Write two bytes into the given port (big-endian) *)
val outw_be : int -> int -> unit

(** Write two bytes into the given port (little-endian) *)
val outw_le : int -> int -> unit

(** Read four bytes from the given port (native) *)
external inl : int -> (int32 [@unboxed]) = "caravan_io_inl_bc" "caravan_io_inl" [@@noalloc]

(** Read four bytes from the given port byte by byte (native) *)
external inl8 : int -> (int32 [@unboxed]) = "caravan_io_inl8_bc" "caravan_io_inl8" [@@noalloc]

(** Read four bytes from the given port (big-endian) *)
val inl_be : int -> int32

(** Read four bytes from the given port (little-endian) *)
val inl_le : int -> int32

(** Write four bytes into the given port (native) *)
external outl : int -> (int32 [@unboxed]) -> unit
              = "caravan_io_outl_bc" "caravan_io_outl" [@@noalloc]

(** Write four bytes into the given port (big-endian) *)
val outl_be : int -> int32 -> unit

(** Write four bytes into the given port (little-endian) *)
val outl_le : int -> int32 -> unit

(** Read data from the given port *)
val read : 'a Data.t -> int -> 'a

(** Read data from the given port byte by byte *)
val read8 : 'a Data.t -> int -> 'a

(** Skip bytes from the given port *)
external skip : int -> int -> unit = "caravan_io_skip" [@@noalloc]

(** Write data to the given port *)
val write : 'a Data.t -> int -> 'a -> unit
