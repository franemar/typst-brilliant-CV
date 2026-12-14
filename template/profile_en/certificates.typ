// Imports
#import "@preview/brilliant-cv:4.1.1": cv-honor, cv-section

#cv-section("Certificates & Awards")
#let input-path = sys.inputs.at("input_path", default: ".")
#let certificates = toml(input-path + "/certificates.toml")

#for c in certificates.certificates [

  #cv-honor(
    date: c.date,
    title: c.title,
    issuer: c.issuer,
    url: c.at("url", default: ""),
    location: c.location,
  )
  
]


//Allow to set the section break after the last entry
#if "section-break" in certificates {
  eval(certificates.section-break)
}
