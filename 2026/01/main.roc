app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
	roc: "nightly-2026-11-14-a87808d",
}

import cli.IOErr
import cli.Path
import cli.Stdout

main! = |args| {

	lines = Path
    .from_os_str(args.first()?)
    .read_utf8!()?
    .trim()
    .split_on("\n")

	solve_part1!(lines)?
  solve_part2!(lines)?

	Ok({})
}

solve_part1! : List(Str) => Try({}, [StdoutErr(IOErr), Interrupted])
solve_part1! = |moves| {
  res = frequencies(moves)
      .to_list()
      .sort_by_reversed(|(_, v)| v)
      .sublist({start: 0, len: 3})
      .map(|(k, _)| k)
      .keep_oks(I64.from_str)
      .fold(1, I64.times)

	Stdout.line!("[ANS] part 1: ${Str.inspect(res)}")
}

solve_part2! : List(Str) => Try({}, [StdoutErr(IOErr), Interrupted])
solve_part2! = |moves| {
  res = frequencies(moves)
      .to_list()
      .sort_by(|(_, v)| v)
      .sublist({start: 0, len: 3})
      .map(|(k, _)| k)
      .keep_oks(I64.from_str)
      .fold(1, I64.times)

	Stdout.line!("[ANS] part 2: ${Str.inspect(res)}")
}

frequencies : List(Str) => Dict(Str, I64)
frequencies = |moves|
  moves
    .fold(Dict.empty(), |map, id| {
      map.update(id, |maybe_val| {
        match maybe_val {
          Ok(val) => Ok(val + 1),
          _ => Ok(1)
        }
    })
  })
