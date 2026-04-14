let () =
  let engine = Matching_engine.Matcher.create () in
  let sched = Matching_engine.Scheduler.create engine in
  Matching_engine.Scheduler.run sched Matching_engine.Trader.launch_demo;
  Matching_engine.Matcher.print_summary engine
