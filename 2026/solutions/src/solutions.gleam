import gleam/io

import gleam/dict
import gleam/int
import gleam/list
import gleam/string
import simplifile

pub fn main() {
  echo "Solving day 1"

  let file_read = simplifile.read("./inputs/01/full_input.csv")

  let input_lines = case file_read {
    Ok(contents) -> contents |> string.split("\n")
    _ -> []
  }

  let solution = solve_01b(input_lines)

  io.println(solution |> int.to_string)
}

// Find the three least common ids, and multiply
pub fn solve_01b(input_lines: List(String)) -> Int {
  let occurences =
    input_lines
    // Need to remove non-number ids
    |> list.filter(keeping: fn(id_string) {
      case int.parse(id_string) {
	Ok(_) -> True
	_ -> False
      }
    })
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

  let bottom_three_occurences =
    occurences
    |> dict.to_list()
    |> list.sort(by: fn(first_recording, second_recording) {
      let #(_, first_count) = first_recording
      let #(_, second_count) = second_recording

      // Smallest to biggest
      int.compare(first_count, second_count)
    })
    |> list.take(3)

  bottom_three_occurences
  |> list.map(fn(count) {
    let #(id, _) = count
    case int.parse(id) {
      Ok(id_as_int) -> id_as_int
      _ -> 1
    }
  })
  |> list.fold(from: 1, with: int.multiply)
}

// Find the three most common ids, and multiply
pub fn solve_01a(input_lines: List(String)) -> Int {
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

  let top_three_occurences =
    occurences
    |> dict.to_list()
    |> list.sort(by: fn(first_recording, second_recording) {
      let #(_, first_count) = first_recording
      let #(_, second_count) = second_recording

      // Inverse sort, biggest to smallest
      int.compare(second_count, first_count)
    })
    |> list.take(3)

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
