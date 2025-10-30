pub type MyList(a) {
  Empty
  ListNode(a, MyList(a))
}

pub fn singleton(x: a) -> MyList(a) {
  ListNode(x, Empty)
}

pub fn insert(xs: MyList(a), x: a) -> MyList(a) {
  ListNode(x, xs)
}

pub fn map(xs: MyList(a), cb: fn(a) -> b) -> MyList(b) {
  map_(xs, Empty, cb)
}

pub fn map_(xs: MyList(a), acc: MyList(b), cb: fn(a) -> b) -> MyList(b) {
  case xs {
    Empty -> acc
    ListNode(x, xs) -> map_(xs, ListNode(cb(x), acc), cb)
  }
}

pub fn head(my_list: MyList(a)) -> Result(a, Nil) {
  case my_list {
    Empty -> Error(Nil)
    ListNode(x, _xs) -> Ok(x)
  }
}

pub fn to_list(my_list: MyList(a)) -> List(a) {
  my_list
  |> reverse
  |> to_list_([])
}

fn to_list_(my_list: MyList(a), acc: List(a)) -> List(a) {
  case my_list {
    Empty -> acc
    ListNode(x, xs) -> {
      to_list_(xs, [x, ..acc])
    }
  }
}

pub fn reverse(my_list: MyList(a)) -> MyList(a) {
  reverse_(my_list, Empty)
}

fn reverse_(my_list: MyList(a), acc: MyList(a)) -> MyList(a) {
  case my_list {
    Empty -> acc
    ListNode(x, xs) -> reverse_(xs, ListNode(x, acc))
  }
}

pub fn length(my_list: MyList(a)) -> Int {
  length_(my_list, 0)
}

fn length_(my_list: MyList(a), count: Int) -> Int {
  case my_list {
    Empty -> count
    ListNode(_x, xs) -> length_(xs, count + 1)
  }
}
