external bswap16 : int -> int = "%bswap16"
external bswap32 : int32 -> int32 = "%bswap_int32"
external bswap64 : int64 -> int64 = "%bswap_int64"

let[@inline always] le16 x = if Sys.big_endian then bswap16 x else x
let[@inline always] be16 x = if Sys.big_endian then x else bswap16 x
let[@inline always] le32 x = if Sys.big_endian then bswap32 x else x
let[@inline always] be32 x = if Sys.big_endian then x else bswap32 x
let[@inline always] hi32 x = Int64.shift_right_logical x 32 |> Int64.to_int32
let lo32 = Int64.to_int32
let[@inline always] le64 x = if Sys.big_endian then bswap64 x else x
let[@inline always] be64 x = if Sys.big_endian then x else bswap64 x
let[@inline always] to64 x = Int64.logand (Int64.of_int32 x) 0xffff_ffffL
