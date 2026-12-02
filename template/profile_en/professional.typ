// Imports
#import "@preview/brilliant-cv:4.1.1": (
  cv-entry, cv-entry-continued, cv-entry-start, cv-section,
)


#cv-section("Professional Experience")

#let entry = toml("professional.toml")
#let date = ""

#for entry in entry.entry {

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
        logo: image(
          entry.logo.image,
          alt: entry.logo.alt,
        ),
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
      logo: image(
        entry.logo.image,
        alt: entry.logo.alt,
      )
    )
  }
}
