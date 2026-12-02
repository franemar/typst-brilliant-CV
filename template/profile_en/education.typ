// Imports
#import "@preview/brilliant-cv:4.1.1": cv-entry, cv-section, h-bar


#cv-section("Education")

#let education = toml("education.toml")
#let date = ""

#for edu in education.education {

  if type(edu.date) == array {
    date = list(..edu.date, tight: false)
  } else {
    date = edu.date
  }

  cv-entry(
    title: edu.title,
    society: edu.society,
    date: date,
    location: edu.location,
    logo: image(
      edu.logo.image,
      alt: edu.logo.alt,
    ),
    description: list(..edu.description),
    tags: edu.at("tags", default: ())
  )
}
