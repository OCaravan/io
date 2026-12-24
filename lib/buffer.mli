(** This module provides primitives to interact with buffers *)

(** The type of buffers *)
type t = Bigarray.((char, int8_unsigned_elt, c_layout) Array1.t)

(** Get a buffer’s memory address *)
external addr : t -> (int64 [@unboxed]) = "caravan_io_bufaddr_bc" "caravan_io_bufaddr" [@@noalloc]

(** Read one byte from the given buffer *)
external get8 : t -> int -> char = "%caml_ba_unsafe_ref_1"

(** Write one byte to the given buffer *)
external set8 : t -> int -> char -> unit = "%caml_ba_unsafe_set_1"

(** Read two bytes from the given buffer (native) *)
external get16 : t -> int -> int = "%caml_bigstring_get16u"

(** Read two bytes from the given buffer (big-endian) *)
val get16_be : t -> int -> int

(** Read two bytes from the given buffer (little-endian) *)
val get16_le : t -> int -> int

(** Write two bytes to the given buffer (native) *)
external set16 : t -> int -> int -> unit = "%caml_bigstring_set16u"

(** Write two bytes to the given buffer (big-endian) *)
val set16_be : t -> int -> int -> unit

(** Write two bytes to the given buffer (little-endian) *)
val set16_le : t -> int -> int -> unit

(** Read four bytes from the given buffer (native) *)
external get32 : t -> int -> int32 = "%caml_bigstring_get32u"

(** Read four bytes from the given buffer (big-endian) *)
val get32_be : t -> int -> int32

(** Read four bytes from the given buffer (little-endian) *)
val get32_le : t -> int -> int32

(** Write four bytes to the given buffer (native) *)
external set32 : t -> int -> int32 -> unit = "%caml_bigstring_set32u"

(** Write four bytes to the given buffer (big-endian) *)
val set32_be : t -> int -> int32 -> unit

(** Write four bytes to the given buffer (little-endian) *)
val set32_le : t -> int -> int32 -> unit

(** Read eight bytes from the given buffer (native) *)
external get64 : t -> int -> int64 = "%caml_bigstring_get64u"

(** Read eight bytes from the given buffer (big-endian) *)
val get64_be : t -> int -> int64

(** Read eight bytes from the given buffer (little-endian) *)
val get64_le : t -> int -> int64

(** Write eight bytes to the given buffer (native) *)
external set64 : t -> int -> int64 -> unit = "%caml_bigstring_set64u"

(** Write eight bytes to the given buffer (big-endian) *)
val set64_be : t -> int -> int64 -> unit

(** Write eight bytes to the given buffer (little-endian) *)
val set64_le : t -> int -> int64 -> unit

(** Read data from the given buffer *)
val read : 'a Data.t -> t -> int -> 'a

(** Write data to the given buffer *)
val write : 'a Data.t -> t -> int -> 'a -> unit

(** Copy a buffer to a string *)
val to_string : t -> string

(** Create a buffer *)
val create : int -> t

(** Fill a buffer *)
val fill : t -> char -> unit

(** Get a buffer’s size *)
val length : t -> int
