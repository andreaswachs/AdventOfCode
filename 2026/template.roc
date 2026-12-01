app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
	roc: "nightly-2026-11-14-a87808d",
}

import cli.IOErr
import cli.Path
import cli.Stdout

main! = |args| {

  # TODO: adjust reading of input, might not want to split by line all the time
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
solve_part1! = |lines| {

  _ = lines
  res = "TODO"
	Stdout.line!("[ANS] part 1: ${Str.inspect(res)}")
}

solve_part2! : List(Str) => Try({}, [StdoutErr(IOErr), Interrupted])
solve_part2! = |lines| {

  _ = lines
  res = "TODO"
	Stdout.line!("[ANS] part 2: ${Str.inspect(res)}")
}
