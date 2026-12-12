import gleam/io

import gleam/string
import gleam/int
import gleam/list
import simplifile

import day01/solution as day01

pub fn main() {
  echo "Solving day 3"

  let file_read = simplifile.read("./inputs/01/full_input.csv")

  //
  // let raw_input = case file_read {
  //   Ok(contents) -> contents
  //   Error(error) -> {
  //     echo error
  //     ""
  //   }
  // }

  //let input_lines = raw_input |> string.split("\n")


  let test_input =
    "#.#.#
.....
#.#.#
.....
#.#.#"

  let test_input_lines = test_input |> string.split("\n")

  
  echo test_input_lines

  let solution = solve_03a(test_input_lines)

  io.println(solution |> int.to_string)
}

pub fn solve_03a(lines: List(String)) -> Int {
  let forest_map = map_forest(lines)
  echo forest_map
  0
}


// Create triples of coordinates + length of horizontal line
fn map_forest(forest_rows: List(String)) {
  map_forest_recursive(0, forest_rows)
}

fn map_forest_recursive(
  row_index: Int,
  remaining_rows: List(String)
) {
  case remaining_rows {
    [current_row, ..rest] -> {
      echo current_row
      let rest_of_forest = map_forest_recursive(row_index + 1, rest)
      [#(row_index,0,0), ..rest_of_forest]
    }
    [] -> []
  }
}


//fn map_row(row_index: Int, row: String)

fn map_row_recursive(
  distance: Int,
  rest_of_row: List(String),
  found_distances: List(Int)) {

  
// For each column
  // Is this a tree?
// For each following column
// Is this also a tree?
}





