open Types

type t = {
  book : Order_book.t;
  mutable trades : trade list;
}

let create () = { book = Order_book.create (); trades = [] }

let record_trade engine trade =
  engine.trades <- trade :: engine.trades;
  Printf.printf "%s\n" (pp_trade trade)

let submit engine order =
  let rec match_buy incoming =
    match Order_book.best_sell engine.book with
    | Some sell when incoming.qty > 0 && sell.price <= incoming.price ->
        ignore (Order_book.pop_best_sell engine.book);
        let qty = min incoming.qty sell.qty in
        let trade =
          {
            buy_order_id = incoming.id;
            sell_order_id = sell.id;
            price = sell.price;
            qty;
          }
        in
        record_trade engine trade;
        let incoming' = { incoming with qty = incoming.qty - qty } in
        let sell' = { sell with qty = sell.qty - qty } in
        if sell'.qty > 0 then Order_book.add_sell engine.book sell';
        match_buy incoming'
    | _ ->
        if incoming.qty > 0 then Order_book.add_buy engine.book incoming
  in
  let rec match_sell incoming =
    match Order_book.best_buy engine.book with
    | Some buy when incoming.qty > 0 && buy.price >= incoming.price ->
        ignore (Order_book.pop_best_buy engine.book);
        let qty = min incoming.qty buy.qty in
        let trade =
          {
            buy_order_id = buy.id;
            sell_order_id = incoming.id;
            price = buy.price;
            qty;
          }
        in
        record_trade engine trade;
        let incoming' = { incoming with qty = incoming.qty - qty } in
        let buy' = { buy with qty = buy.qty - qty } in
        if buy'.qty > 0 then Order_book.add_buy engine.book buy';
        match_sell incoming'
    | _ ->
        if incoming.qty > 0 then Order_book.add_sell engine.book incoming
  in
  Printf.printf "SUBMIT %s\n" (pp_order order);
  match order.side with
  | Buy -> match_buy order
  | Sell -> match_sell order

let print_summary engine =
  Printf.printf "\n=== FINAL ORDER BOOK ===\n%s\n" (Order_book.snapshot engine.book);
  Printf.printf "\n=== TRADES (%d) ===\n" (List.length engine.trades);
  engine.trades |> List.rev |> List.iter (fun t -> Printf.printf "%s\n" (pp_trade t))
