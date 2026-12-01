///|
async fn run_jsonschema(target : String) -> Unit {
  let str = @fs.read_file(target).text()
  let raw_json : Json = @json.parse(str)
  let validator = @jsonschema.build_validator(raw_json)
  let instance : Json = 1
  let result = validator.validate(instance)
  println(@debug.to_string(result))
}

///|
async fn main {
  let arg = @env.args().get(1)
  guard arg is Some(path) else {
    println("Usage: main.mbt <path-to-jsonschema>")
    return
  }
  println("Reading file: " + path)
  run_jsonschema(path) catch {
    err => println(Show::to_string(err))
  }
}
