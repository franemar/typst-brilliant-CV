// Imports
#import "@preview/brilliant-cv:4.1.1": cv-entry, cv-section, h-bar


#cv-section("Education")

#let input-path = sys.inputs.at("input_path", default: ".")
#let education = toml(input-path + "/education.toml")
#let date = ""
#let logo = ""

#for edu in education.education {

  if type(edu.date) == array {
    date = list(..edu.date, tight: false)
  } else {
    date = edu.date
  }

  if edu.logo != "" {
      logo = image(
        edu.logo.image,
        alt: edu.logo.alt,
      )
  } else {
    logo = ""
  }

  cv-entry(
    title: edu.title,
    society: edu.society,
    date: date,
    location: edu.location,
    logo: logo,
    description: list(..edu.description),
    tags: edu.at("tags", default: ())
  )
}

//Allow to set the section break after the last entry
#if "section-break" in education {
  eval(education.section-break)
}
