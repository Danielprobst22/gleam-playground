import duck_db/duckdbex
import gleam/io
import gleam/list

pub fn main() -> Nil {
  io.println("Hello from playground!")

  let assert Ok(db) = echo duckdbex.open_in_memory_db()
  io.println("Opened DB")

  let assert Ok(connection) = echo duckdbex.connect(db)
  io.println("Opened connection")

  let assert Ok(query_result) =
    echo duckdbex.run_query(connection, "select 42;")
  io.println("Executed query")

  let assert Ok(values) = echo duckdbex.fetch_all(query_result)
  values |> list.each(fn(value) { echo value })

  Nil
}
