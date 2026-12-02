app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
	roc: "nightly-2026-11-14-a87808d",
}

import cli.IOErr
import cli.Path
import cli.Stdout

main! = |args| {

	lines : List(Str)
	lines = Path
    .from_os_str(args.first()?)
    .read_utf8!()?
    .trim()
    .to_utf8()
    .iter()
    .map(|byte| Str.from_utf8_lossy([byte]))
    .collect()

	solve_part1!(lines)?
	solve_part2!(lines)?

	Ok({})
}

waypoints : List(Str)
waypoints = [
  "r",
  "o",
  "y",
  "g",
  "b",
  "v",
  "r",
  "o",
  "y",
  "g",
  "b",
  "v",
]

solve_part1! : List(Str) => Try({}, [StdoutErr(IOErr), Interrupted, ListWasEmpty])
solve_part1! = |line| {
  res = line
      .fold(("r", 0), |(curr, dst), next| {
           (next, dst + dist(curr, next))
      })

	Stdout.line!("[ANS] part 1 result: ${Str.inspect(res.1)}")
}

solve_part2! : List(Str) => Try({}, [StdoutErr(IOErr), Interrupted])
solve_part2! = |line| {
  res = do_part2("r", line, 0)
	Stdout.line!("[ANS] part 2: ${Str.inspect(res)}")
}

do_part2 : Str, List(Str), I64 -> I64
do_part2 = |curr, line, acc| {
  match line {
    [] => acc
    _ =>  {
      distances = line
      .map(|wp| (wp, dist(curr, wp)))
      .sort_by_reversed(|(_, dst)| dst)

      rst = distances.drop_at(0).map(|(wp, _)| wp)
      next = distances.first().ok_or(("r", 0))
      do_part2(next.0, rst, acc + next.1 )
    }
  }

}

dist : Str, Str -> I64
dist = |src, dst| {
  match src == dst {
      True => 6,
      False => {
        # This ok_or business is hella ugly but I need to contend with Try
        # and I'll just swallow issues here to keep the function signature
        # "clean"
        src_idx = waypoints.find_first_index(|c| c == src).ok_or(999.U64)
        var $dst_idx = waypoints.find_first_index(|c| c == dst).ok_or(999.U64)
        if src_idx > $dst_idx {
          $dst_idx = waypoints.find_last_index(|c| c == dst).ok_or(999.U64)
        }

        U64.to_i64_wrap($dst_idx) - U64.to_i64_wrap(src_idx)
      }
    }
}

expect dist("r", "r") == 6
expect dist("r", "o") == 1
expect dist("r", "v") == 5
expect dist("v", "r") == 1
