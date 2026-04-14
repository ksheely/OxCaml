open Types

let mk_order ~id ~trader ~side ~price ~qty ~timestamp =
  { id; trader; side; price; qty; timestamp }

let scripted_trader ~name orders () =
  List.iter
    (fun order ->
      Scheduler.submit order;
      Scheduler.yield ())
    orders;
  Printf.printf "%s finished\n" name

let launch_demo () =
  let trader_a_orders =
    [
      mk_order ~id:1 ~trader:"alice" ~side:Buy ~price:101 ~qty:5 ~timestamp:1;
      mk_order ~id:3 ~trader:"alice" ~side:Buy ~price:99 ~qty:3 ~timestamp:3;
    ]
  in
  let trader_b_orders =
    [
      mk_order ~id:2 ~trader:"bob" ~side:Sell ~price:100 ~qty:2 ~timestamp:2;
      mk_order ~id:4 ~trader:"bob" ~side:Sell ~price:101 ~qty:5 ~timestamp:4;
    ]
  in
  Scheduler.fork (scripted_trader ~name:"alice" trader_a_orders);
  Scheduler.fork (scripted_trader ~name:"bob" trader_b_orders)
