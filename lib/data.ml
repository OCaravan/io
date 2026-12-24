type endianness = BE | LE

type _ t =
  | String : int -> string t
  | Uint8 : char t
  | Uint16 : endianness -> int t
  | Uint32 : endianness -> int32 t
  | Uint64 : endianness -> int64 t
