import gleam/int
import gleam/list

type Id =
  Int

pub type Note {
  NoteNode(id: Id, description: String)
}

pub type Draft {
  Draft(String)
}

pub fn add(xs: List(Note), x: Draft) -> List(Note) {
  let ran_number = int.random(100) + int.random(5)
  let id = int.random(ran_number)

  let Draft(desc) = x
  list.append(xs, [NoteNode(id, desc)])
}

// pub fn remove(xs: List(String), x: String) -> List(String) {
//   list.filter(xs, fn(xx) { xx != x })
// }
pub fn remove(xs: List(Note), id: Int) -> List(Note) {
  list.filter(xs, fn(x) { x.id != id })
}

pub fn find_first_by_description(
  xs: List(Note),
  desc: String,
) -> Result(Note, Nil) {
  list.find(xs, fn(x) { x.description == desc })
}

pub fn find_by_id(xs: List(Note), id: Id) -> Result(Note, Nil) {
  list.find(xs, fn(x) { x.id == id })
}
