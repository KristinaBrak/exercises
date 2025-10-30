import gleam/io
import gleam/list
import gleam/string
import my_maybe.{type Maybe, Just, Nothing}

pub fn my_last(items: List(a)) -> Maybe(a) {
  case items {
    [] -> Nothing
    [item] -> Just(item)
    [_, ..rest] -> my_last(rest)
  }
}

pub fn my_but_last(items: List(a)) -> a {
  case items {
    [] -> panic as "Empty list!"
    [_] -> panic as "Too few elements"
    [item, _] -> item
    [_, ..rest] -> my_but_last(rest)
  }
}

pub fn element_at(items: List(a), index: Int) -> a {
  case items {
    [] -> panic as "Index out of bound"
    [item, ..rest] -> {
      case index {
        idx if idx < 0 -> panic as "Illegal index"
        1 -> item
        _ -> element_at(rest, index - 1)
      }
    }
  }
}

pub fn my_reverse(items: List(a)) -> List(a) {
  my_reverse_(items, [])
}

fn my_reverse_(items: List(a), kibiras: List(a)) -> List(a) {
  case items {
    [] -> kibiras
    [item, ..rest] -> my_reverse_(rest, [item, ..kibiras])
  }
}

//  [1 2 3 4]   | [   ]
//  [ 2 3 4]   | [1   ]
//  [ 3 4]   | [2 1   ]
//  [  4]   | [ 3 2 1 ]
//  [ ]   | [ 4 3 2 1 ]

pub fn is_palindrome(items: List(a)) -> Bool {
  let reversed = my_reverse(items)
  is_palindrome_(items, reversed)
}

fn is_palindrome_(xs, ys) -> Bool {
  case xs {
    [x, ..xs] -> {
      let assert [y, ..ys] = ys
      case x == y {
        True -> is_palindrome_(xs, ys)
        False -> False
      }
    }
    [] ->
      case ys {
        [] -> True
        _ -> False
      }
  }
}

pub fn my_map(xs: List(a), cb: fn(a) -> b) -> List(b) {
  my_map_(xs, [], cb) |> my_reverse
}

fn my_map_(xs, ys, cb) {
  case xs {
    [] -> ys
    [x, ..xs] -> my_map_(xs, [cb(x), ..ys], cb)
  }
}

pub fn my_filter(xs: List(a), predicate: fn(a) -> Bool) -> List(a) {
  my_filter_(xs, [], predicate) |> my_reverse
}

fn my_filter_(xs, ys, predicate) {
  case xs {
    [] -> ys
    [x, ..xs] -> {
      case predicate(x) {
        True -> my_filter_(xs, [x, ..ys], predicate)
        False -> my_filter_(xs, ys, predicate)
      }
    }
  }
}

pub fn my_fold(over xs: List(a), from init: b, with cb: fn(b, a) -> b) -> b {
  case xs {
    [] -> init
    [x, ..xs] -> my_fold(xs, cb(init, x), cb)
  }
}

pub fn my_find(xs: List(a), cb: fn(a) -> Bool) -> Maybe(a) {
  case xs {
    [] -> Nothing
    [x, ..xs] -> {
      case cb(x) {
        True -> Just(x)
        False -> my_find(xs, cb)
      }
    }
  }
}

pub fn flatten(xs: NestedList(a)) -> List(a) {
  case xs {
    Box(x) -> [x]
    NestedList(xs) -> list.flat_map(xs, flatten)
  }
}

pub type NestedList(a) {
  Box(a)
  NestedList(List(NestedList(a)))
}

pub fn compress(xs: List(a)) -> List(a) {
  compress_(xs, []) |> my_reverse
}

pub fn compress_(xs: List(a), acc: List(a)) -> List(a) {
x
  }
}

pub fn run() {
  let custom_list: NestedList(Int) =
    NestedList([
      Box(1),
      NestedList([Box(2), Box(3), Box(3), Box(3)]),
      NestedList([NestedList([Box(4)]), Box(5)]),
    ])
  io.debug(custom_list |> string.inspect)

  io.debug(flatten(custom_list))
  io.debug(flatten(custom_list) |> compress)
}
