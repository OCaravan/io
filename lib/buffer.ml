type t = Bigarray.((char, int8_unsigned_elt, c_layout) Array1.t)

external blit : t -> bytes -> int -> unit = "caravan_io_blit" [@@noalloc]
external addr : t -> (int64 [@unboxed]) = "caravan_io_bufaddr_bc" "caravan_io_bufaddr" [@@noalloc]

external get8 : t -> int -> char = "%caml_ba_unsafe_ref_1"
external get16 : t -> int -> int = "%caml_bigstring_get16u"
external get32 : t -> int -> int32 = "%caml_bigstring_get32u"
external get64 : t -> int -> int64 = "%caml_bigstring_get64u"
external set8 : t -> int -> char -> unit = "%caml_ba_unsafe_set_1"
external set16 : t -> int -> int -> unit = "%caml_bigstring_set16u"
external set32 : t -> int -> int32 -> unit = "%caml_bigstring_set32u"
external set64 : t -> int -> int64 -> unit = "%caml_bigstring_set64u"

let[@inline always] get16_be buf off = get16 buf off |> Int.be16
let[@inline always] get16_le buf off = get16 buf off |> Int.le16
let[@inline always] set16_be buf off v = Int.be16 v |> set16 buf off
let[@inline always] set16_le buf off v = Int.le16 v |> set16 buf off
let[@inline always] get32_be buf off = get32 buf off |> Int.be32
let[@inline always] get32_le buf off = get32 buf off |> Int.le32
let[@inline always] set32_be buf off v = Int.be32 v |> set32 buf off
let[@inline always] set32_le buf off v = Int.le32 v |> set32 buf off
let[@inline always] get64_be buf off = get64 buf off |> Int.be64
let[@inline always] get64_le buf off = get64 buf off |> Int.le64
let[@inline always] set64_be buf off v = Int.be64 v |> set64 buf off
let[@inline always] set64_le buf off v = Int.le64 v |> set64 buf off

let[@inline always] read : type a. a Data.t -> t -> int -> a = fun ty buf off -> match ty with
  | Uint8 -> get8 buf off
  | Uint16 BE -> get16_be buf off
  | Uint16 LE -> get16_le buf off
  | Uint32 BE -> get32_be buf off
  | Uint32 LE -> get32_le buf off
  | Uint64 BE -> get64_be buf off
  | Uint64 LE -> get64_le buf off
  | _ -> invalid_arg "Buffer.read"

let[@inline always] write : type a. a Data.t -> t -> int -> a -> unit = fun ty buf off v ->
  match ty with
  | Uint8 -> set8 buf off v
  | Uint16 BE -> set16_be buf off v
  | Uint16 LE -> set16_le buf off v
  | Uint32 BE -> set32_be buf off v
  | Uint32 LE -> set32_le buf off v
  | Uint64 BE -> set64_be buf off v
  | Uint64 LE -> set64_le buf off v
  | _ -> invalid_arg "Buffer.write"

let length = Bigarray.Array1.dim

let[@inline always] to_string buf =
  let len = length buf in
  let dst = Bytes.create len in
  blit buf dst len;
  Bytes.unsafe_to_string dst

let create len =
  if len <= 0 then invalid_arg "Buffer.alloc";
  Bigarray.(Array1.create char c_layout) len

let fill = Bigarray.Array1.fill
