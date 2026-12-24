external inb : int -> char = "caravan_io_inb" [@@noalloc]
external insb : int -> Buffer.t -> unit = "caravan_io_insb" [@@noalloc]
external insb_bytes : int -> bytes -> unit = "caravan_io_insb_bytes" [@@noalloc]
external outb : int -> char -> unit = "caravan_io_outb" [@@noalloc]
external inw : int -> int = "caravan_io_inw" [@@noalloc]
external inw8 : int -> int = "caravan_io_inw8" [@@noalloc]
external outw : int -> int -> unit = "caravan_io_outw" [@@noalloc]
external inl : int -> (int32 [@unboxed]) = "caravan_io_inl_bc" "caravan_io_inl" [@@noalloc]
external inl8 : int -> (int32 [@unboxed]) = "caravan_io_inl8_bc" "caravan_io_inl8" [@@noalloc]
external outl : int -> (int32 [@unboxed]) -> unit
              = "caravan_io_outl_bc" "caravan_io_outl" [@@noalloc]
external skip : int -> int -> unit = "caravan_io_skip" [@@noalloc]

let[@inline always] inw_le port = inw port |> Int.le16
let[@inline always] inw_be port = inw port |> Int.be16
let[@inline always] outw_le port x = Int.le16 x |> outw port
let[@inline always] outw_be port x = Int.be16 x |> outw port
let[@inline always] inl_le port = inl port |> Int.le32
let[@inline always] inl_be port = inl port |> Int.be32
let[@inline always] outl_le port x = Int.le32 x |> outl port
let[@inline always] outl_be port x = Int.be32 x |> outl port

let[@inline always] read_string port n =
  let buf = Bytes.create n in
  insb_bytes port buf;
  Bytes.unsafe_to_string buf

let[@inline always] read : type a. a Data.t -> int -> a = fun t port -> match t with
  | String n -> read_string port n
  | Uint8 -> inb port
  | Uint16 BE -> inw_be port
  | Uint16 LE -> inw_le port
  | Uint32 BE -> inl_be port
  | Uint32 LE -> inl_le port
  | _ -> invalid_arg "Port.read"

let[@inline always] read8 : type a. a Data.t -> int -> a = fun t port -> match t with
  | String n -> read_string port n
  | Uint8 -> inb port
  | Uint16 BE -> Int.be16 (inw8 port)
  | Uint16 LE -> Int.le16 (inw8 port)
  | Uint32 BE -> Int.be32 (inl8 port)
  | Uint32 LE -> Int.le32 (inl8 port)
  | _ -> invalid_arg "Port.read8"

let[@inline always] write : type a. a Data.t -> int -> a -> unit = fun ty port v -> match ty with
  | Uint8 -> outb port v
  | Uint16 BE -> outw_be port v
  | Uint16 LE -> outw_le port v
  | Uint32 BE -> outl_be port v
  | Uint32 LE -> outl_le port v
  | _ -> invalid_arg "Port.write"
