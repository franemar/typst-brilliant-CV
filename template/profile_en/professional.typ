// Imports
#import "@preview/brilliant-cv:4.1.1": (
  cv-entry, cv-entry-continued, cv-entry-start, cv-section,
)


#cv-section("Professional Experience")

#let input-path = sys.inputs.at("input_path", default: ".")
#let professional = toml(input-path + "/professional.toml")


#context {
  let first-page = 1
  let logo = ""
  let date = ""

  for entry in professional.entry {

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

    /*context {
      let current-page = counter(page).get().at(0)
    
      if current-page > previous-page {

        if "section-continuation-msg" in professional {
          [#professional.section-continuation-msg]
          previous-page = current-page
        }
      }
    }*/
  }
}


//Allow to set the section break after the last entry
#if "section-break" in professional {
  eval(professional.section-break)
}
