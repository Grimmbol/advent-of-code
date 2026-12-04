import gleam/io

import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  echo "Solving day 2b"

  let file_read = simplifile.read("./inputs/02/full_input_a.csv")

  let raw_input = case file_read {
    Ok(contents) -> contents
    Error(error) -> {
      echo error
      ""
    }
  }

  //let input_lines = raw_input |> string.split("\n")

  //echo raw_input

  let test_input = "roygbvroygbvroygbv"
  echo test_input

  //  let solved_order = solve_02b(raw_input)
  let solved_order = solve_02b(test_input)
  echo solved_order

  let solution = solve_02a(solved_order)

  io.println(solution |> int.to_string)
}

pub fn solve_02b(input: String) -> String {
  // First, count all occurences

  let command_positions = input |> letters_to_indices

  let counts =
    [0, 1, 2, 3, 4, 5]
    |> list.map(fn(command) {
      let occurences =
        command_positions
        |> count_occurences_of_position(command)

      #(occurences, command)
    })

  echo counts

  // As we want to move as far as we can between command loops,
  // we  move to the farthest command from the current.
  // This means traversing the list in reverse
//(with the exception of the initial position 0, as we want to complete
// looping here first)
  let solution_plan = case counts {
    [head, ..rest] -> {
      let reversed_rest = list.reverse(rest)
      [head, ..reversed_rest]
    }
    _ -> []
  }

  echo solution_plan

  // Dummy return while developing
  solution_plan |> plan_to_string
}

fn plan_to_string(solution_plan: List(#(Int, Int))) -> String {
  solution_plan |> list.fold(from: "", with: fn(so_far, plan_step){
    let #(occurences, command) = plan_step
    let command_letter = index_to_string(command)
    let command_letters = command_letter
    |> list.repeat(occurences)
    |> string.concat

    
    so_far <> command_letters
  })
}

fn count_occurences_of_position(
  command_positions: List(Int),
  command_to_count: Int,
) {
  command_positions
  |> list.fold(from: 0, with: fn(count, command) {
    case command == command_to_count {
      True -> count + 1
      _ -> count
    }
  })
}

// How long does the robot move?
pub fn solve_02a(input: String) -> Int {
  // The pattern is roygbv
  // Start by translating to offsets
  let command_positions = input |> letters_to_indices

  command_positions
  |> list.fold(
    // We allways start at red, position 0
    from: 0,
    with: get_distance,
  )
}

fn index_to_string(index: Int) -> String {
  case index {
    0 -> "r"
    1 -> "o"
    2 -> "y"
    3 -> "g"
    4 -> "b"
    5 -> "v"
    _ -> ""
  }
} 

fn letters_to_indices(letters: String) -> List(Int) {
  letters
  |> string.to_graphemes()
  |> list.map(fn(letter) {
    case letter {
      "r" -> 0
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
      _ -> -1
    }
  })
  |> list.filter(fn(mapped_index) { mapped_index != -1 })
}

fn get_distance(position: Int, command: Int) {
  let position_index = position |> int.modulo(6)

  let distance_moved =
    position_index
    |> result.map(fn(index) { command - index })
    |> result.map(fn(index) {
      case index {
        0 -> Ok(6)
        _ -> index |> int.modulo(6)
      }
    })
    |> result.flatten()
    |> result.unwrap(0)

  position + distance_moved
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
