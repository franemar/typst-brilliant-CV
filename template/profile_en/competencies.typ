// Imports
#import "@preview/brilliant-cv:4.1.1": (
  cv-section, cv-skill, cv-skill-tag, cv-skill-with-level, h-bar,
)


#cv-section("Leadership & Professional Competencies")

#let input-path = sys.inputs.at("input_path", default: ".")
#let skills = toml(input-path + "/competencies.toml")
#let info = ""

#for skill in skills.competencies {

  if skill.at("tags", default: none) != none {
    info = ""

    for tag in skill.tags {
      info = info + cv-skill-tag(tag)
    }
   } else {
    info = skill.info
   }

  if skill.at("level", default: none) != none [
    #cv-skill-with-level(
      type: skill.type,
      info: info,
      level: skill.level
    )
  ] else [
    #cv-skill(
      type: skill.type,
      info: info
    )
  ]
}

//Allow to set the section break after the last entry
#if "section-break" in skills {
  eval(skills.section-break)
}
