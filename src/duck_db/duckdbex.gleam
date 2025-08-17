import gleam/dynamic.{type Dynamic}
import gleam/dynamic/decode

// --------------------------------------------------------------------------------------------------------------------- //
// Resources
// - Duckdbex docs: https://hexdocs.pm/duckdbex/Duckdbex.html
// - Duckdbex repo: https://github.com/AlexR2D2/duckdbex
// - Relevant Elixir code: https://github.com/AlexR2D2/duckdbex/blob/v0.3.13/lib/duckdbex.ex
// - C++ NIF for calling DuckDB: https://github.com/AlexR2D2/duckdbex/blob/v0.3.13/c_src/nif.cpp#L80
// - DuckDB C API docs: https://duckdb.org/docs/stable/clients/c/api
// --------------------------------------------------------------------------------------------------------------------- //

// Representation in Elixir: @type reason() :: :atom | binary()
pub type ErrorReason

pub type Db

pub type Connection

pub type QueryResult

@external(erlang, "Elixir.Duckdbex", "open")
pub fn open_in_memory_db() -> Result(Db, ErrorReason)

// TODO define close_db()

@external(erlang, "Elixir.Duckdbex", "connection")
pub fn connect(db: Db) -> Result(Connection, ErrorReason)

// TODO define disconnect()

@external(erlang, "Elixir.Duckdbex", "query")
pub fn run_query(
  connection: Connection,
  sql_query: String,
) -> Result(QueryResult, ErrorReason)

// TODO define destroy_result()

pub fn fetch_all(
  query_result: QueryResult,
) -> Result(List(Dynamic), ErrorReason) {
  // Returns 'list() | {:error, reason()}'
  // Success case have to be '{:ok, list()}' for out of the box compatibility with gleam Result
  let result = fetch_all_dynamic(query_result)
  todo as "Decode result: Wrap succes case with Ok & Convert error case ':atom | binary()' to just use String"
}

@external(erlang, "Elixir.Duckdbex", "fetch_all")
fn fetch_all_dynamic(query_result: QueryResult) -> Dynamic


// --------------------------------------------------------------------------------------------------------------------- //
// Additional notes
// - Use recommended and write conversion logic from erlang to Gleam Result compatible representation in erlang
//   - See Discord thread: Trouble converting Elixir structs in Gleam
//     - https://discord.com/channels/768594524158427167/1406080112113225769
//   - Example: https://github.com/lpil/pog/blob/main/src/pog_ffi.erl#L96-L102
// - See if C++ NIF definitions in Elixir duckdbex library can be imported and used directly, instead of wrapping Elixir finctions definitions
//   - https://github.com/AlexR2D2/duckdbex/blob/v0.3.13/c_src/nif.cpp#L80
// - Write custom NIF definitions in Rust instead of C++ using Rustler
//   - https://github.com/rusterlium/rustler
// --------------------------------------------------------------------------------------------------------------------- //
