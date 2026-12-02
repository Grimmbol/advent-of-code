import gleam/io

import gleam/dict
import gleam/int
import gleam/list
import gleam/string
import simplifile

pub fn main() {
  io.println("Solving day 1")

  let file_read = simplifile.read("./inputs/01/a_test_input.csv")

  let input_lines = case file_read {
    Ok(contents) -> contents |> string.split("\n")
    _ -> []
  }

  echo input_lines
  echo solve_01(input_lines)
}

// Find the three most common numbers, and multiply
pub fn solve_01(input_lines: List(String)) -> Int {
  let occurences =
    input_lines
    |> list.fold(from: dict.new(), with: fn(recorded_occurences, id) {
      let lookup = recorded_occurences |> dict.get(id)
      case lookup {
        Ok(occurences) -> {
          recorded_occurences |> dict.insert(id, occurences + 1)
        }
        _ -> {
          recorded_occurences |> dict.insert(id, 1)
        }
      }
    })

  echo occurences

  let top_three_occurences =
    occurences
    |> dict.to_list()
    |> list.sort(by: fn(first_recording, second_recording) {
      let #(_, first_count) = first_recording
      let #(_, second_count) = second_recording

      // Inverse sort
      int.compare(second_count, first_count)
    })
    |> echo
    |> list.take(3)


  echo top_three_occurences

  top_three_occurences
  |> list.map(fn(count) {
      let #(id, _) = count
      case int.parse(id) {
	Ok(id_as_int) -> id_as_int
	_ -> 1
      }
  })
  |> list.fold(from: 1, with: int.multiply)
}
