pub type Maybe(something) {
  Just(something)
  Nothing
}

// b = Maybe(h)

pub fn maybe_flatmap(x: Maybe(a), cb: fn(a) -> Maybe(b)) -> Maybe(b) {
  case x {
    Nothing -> Nothing
    Just(something) -> cb(something)
  }
}

pub fn maybe_map(x: Maybe(a), cb: fn(a) -> b) -> Maybe(b) {
  case x {
    Nothing -> Nothing
    Just(something) -> Just(cb(something))
  }
}

pub fn maybe_flaten(x: Maybe(Maybe(a))) -> Maybe(a) {
  case x {
    Just(Just(x)) -> Just(x)
    _ -> Nothing
  }
}

pub fn maybe_unwrap(x: Maybe(a), fallback: a) -> a {
  case x {
    Nothing -> fallback
    Just(x) -> x
  }
}
