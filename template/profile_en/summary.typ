// Imports
#import "@preview/brilliant-cv:4.1.1": (
  cv-section, h-bar,
)


#cv-section("Professional Summary")

#let input-path = sys.inputs.at("input_path", default: ".")
#let summary = toml(input-path + "/summary.toml")

#set par(first-line-indent: (
  amount: 1.5em,
  all: true,
),
  justify: true,
)

#summary.summary


//Allow to set the section break after the last entry
#if "section-break" in summary {
  eval(summary.section-break)
}
