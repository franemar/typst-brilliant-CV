// Imports
#import "@preview/brilliant-cv:4.1.1": (
  cv-entry, cv-entry-continued, cv-entry-start, cv-section,
)


#cv-section("Professional Experience")

#let input-path = sys.inputs.at("input_path", default: ".")
#let entry = toml(input-path + "/professional.toml")
#let date = ""
#let logo = ""

#for entry in entry.entry {

  if entry.entry-type == "root" or entry.entry-type == "full" {

    if entry.logo != "" {
      logo = image(
        entry.logo.image,
        alt: entry.logo.alt,
      )
    } else {
      logo = ""
    }
  }

  if entry.entry-type == "detail" or entry.entry-type == "full" {

    if type(entry.date) == array {
      date = list(..entry.date, tight: false)
    } else {
      date = entry.date
    }

    if entry.entry-type == "full" {
      parbreak()
      cv-entry(
        title: entry.title,
        society: entry.society,
        date: date,
        location: entry.location,
        logo: logo,
        description: list(..entry.description),
        tags: entry.at("tags", default: ())
      )
    
    } else if entry.entry-type == "detail" {
      
      cv-entry-continued(
        title: entry.title,
        date: date,
        description: list(..entry.description),
        tags: entry.at("tags", default: ())
      )

    }

  } else {

    parbreak()
    cv-entry-start(
      society: entry.society,
      location: entry.location,
      logo: logo
    )
  }
}

//Allow to set the section break after the last entry
#if "section-break" in entry {
  eval(entry.section-break)
}
