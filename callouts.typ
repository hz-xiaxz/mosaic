#import "@local/mosaic:0.0.3" as m

#let updated = sys.inputs.at("variant", default: "before") == "after"
#let options = if updated { (compact: true, height: 190pt) } else { (:) }

#show: m.setup.with(
  font: "DejaVu Sans",
  base-size: 24pt,
  overflow: "error",
  colors: (accent: rgb("#245686"), warning: rgb("#9a4b16")),
)

#m.slide(columns: 2)[
  == Repeating a measurement
][
  #m.components.callout(title: [Main result], ..options)[
    Averaging 16 runs cuts standard error fourfold.

    Use one protocol.
  ]
][
  #m.components.callout(role: "warning", title: [Assumptions], ..options)[
    - Runs are independent.
    - Noise variance stays constant.
    - The signal is stable across runs.
  ]
]
