(** Convert 16-bit numbers’ endianness *)
val le16 : int -> int
val be16 : int -> int

(** Convert 32-bit numbers’ endianness *)
val le32 : int32 -> int32
val be32 : int32 -> int32

(** Extract low and high 32-bit numbers from a 64-bit number *)
val lo32 : int64 -> int32
val hi32 : int64 -> int32

(** Convert 64-bit numbers’ endianness *)
val le64 : int64 -> int64
val be64 : int64 -> int64

(** Cast a 32-bit number to a 64-bit one *)
val to64 : int32 -> int64
