import gleam/io

import gleam/string
import gleam/int
import simplifile

import day01/solution as day01

pub fn main() {
  echo "Solving day 1"

  let file_read = simplifile.read("./inputs/01/full_input.csv")

  let raw_input = case file_read {
    Ok(contents) -> contents
    Error(error) -> {
      echo error
      ""
    }
  }

  let input_lines = raw_input |> string.split("\n")
//  echo raw_input

  let solution = day01.solve_01a(input_lines)

  io.println(solution |> int.to_string)
}



