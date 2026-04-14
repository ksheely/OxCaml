open Types

type _ Effect.t += Fork : (unit -> unit) -> unit Effect.t

type _ Effect.t += Yield : unit Effect.t

type _ Effect.t += Submit : order -> unit Effect.t

type task = unit -> unit

type t = {
  engine : Matcher.t;
  run_q : task Queue.t;
}

let create engine = { engine; run_q = Queue.create () }

let enqueue sched task = Queue.push task sched.run_q

let fork f = Effect.perform (Fork f)
let yield () = Effect.perform Yield
let submit order = Effect.perform (Submit order)

let rec handle sched task () =
  match task () with
  | () -> ()
  | exception effect (Fork f), k ->
      enqueue sched (handle sched f);
      continue k ()
  | exception effect Yield, k ->
      enqueue sched (fun () -> continue k ());
      ()
  | exception effect (Submit order), k ->
      Matcher.submit sched.engine order;
      continue k ()

let run sched main =
  enqueue sched (handle sched main);
  while not (Queue.is_empty sched.run_q) do
    let next = Queue.pop sched.run_q in
    next ()
  done
