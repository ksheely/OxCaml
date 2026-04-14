open Types

type t = {
  mutable buys : order list;
  mutable sells : order list;
}

let create () = { buys = []; sells = [] }

let compare_buy a b =
  match Int.compare b.price a.price with
  | 0 -> Int.compare a.timestamp b.timestamp
  | c -> c

let compare_sell a b =
  match Int.compare a.price b.price with
  | 0 -> Int.compare a.timestamp b.timestamp
  | c -> c

let add_buy book order =
  book.buys <- List.sort compare_buy (order :: book.buys)

let add_sell book order =
  book.sells <- List.sort compare_sell (order :: book.sells)

let best_buy book =
  match book.buys with
  | x :: _ -> Some x
  | [] -> None

let best_sell book =
  match book.sells with
  | x :: _ -> Some x
  | [] -> None

let pop_best_buy book =
  match book.buys with
  | x :: xs ->
      book.buys <- xs;
      Some x
  | [] -> None

let pop_best_sell book =
  match book.sells with
  | x :: xs ->
      book.sells <- xs;
      Some x
  | [] -> None

let snapshot book =
  let show_side label orders =
    let lines = orders |> List.map pp_order |> String.concat "\n  " in
    if lines = "" then Printf.sprintf "%s\n  <empty>" label
    else Printf.sprintf "%s\n  %s" label lines
  in
  Printf.sprintf "%s\n%s"
    (show_side "BUY BOOK" book.buys)
    (show_side "SELL BOOK" book.sells)
