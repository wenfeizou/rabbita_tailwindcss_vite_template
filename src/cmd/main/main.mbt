///|
/// Entry point for the CLI or runnable program in this template.
/// Keep main focused; move logic into the library package.
/// Run with `moon run cmd/main` from the project root.
using @rabbita {new}

///|
using @html {div, h1, button}

///|
fn main {
  struct Model {
    count : Int
  }
  enum Msg {
    Inc
    Dec
  }
  let app = @rabbita.simple_cell(
    model={ count: 0 },
    update=(msg, model) => {
      let { count } = model
      match msg {
        Inc => { count: count + 1 }
        Dec => { count: count - 1 }
      }
    },
    view=(dispatch, model) => {
      let class = "p-4 bg-pink-200 w-24 rounded-lg select-none text-center hover:-translate-y-1 hover:shadow-lg active:bg-pink-300 active:shadow-xs transition-all"
      div(class="flex flex-col items-center justify-content gap-6 h-[100px] mx-auto my-10", [
        h1(class="text-2xl font-bold text-center select-none", "\{model.count}"),
        div(class="flex items-center justify-content gap-4", [
          button(class~, on_click=dispatch(Inc), "+"),
          button(class~, on_click=dispatch(Dec), "-"),
        ]),
      ])
    },
  )
  new(app).mount("app")
}
