type side =
  | Buy
  | Sell

let string_of_side = function
  | Buy -> "BUY"
  | Sell -> "SELL"

type order = {
  id : int;
  trader : string;
  side : side;
  price : int;
  qty : int;
  timestamp : int;
}

type trade = {
  buy_order_id : int;
  sell_order_id : int;
  price : int;
  qty : int;
}

let pp_order o =
  Printf.sprintf
    "#%d %s %s %d @ %d (t=%d)"
    o.id o.trader (string_of_side o.side) o.qty o.price o.timestamp

let pp_trade t =
  Printf.sprintf
    "TRADE buy#%d <-> sell#%d | qty=%d @ %d"
    t.buy_order_id t.sell_order_id t.qty t.price
