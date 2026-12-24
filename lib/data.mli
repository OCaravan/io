(** This module provides types describing data types *)

(** The type of endiannesses *)
type endianness = BE | LE

(** The type of data types *)
type _ t =
  | String : int -> string t
  | Uint8 : char t
  | Uint16 : endianness -> int t
  | Uint32 : endianness -> int32 t
  | Uint64 : endianness -> int64 t
