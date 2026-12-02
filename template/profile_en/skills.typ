// Imports
#import "@preview/brilliant-cv:4.1.1": (
  cv-section, cv-skill, cv-skill-tag, cv-skill-with-level, h-bar,
)


#cv-section("Skills")

#let skills = toml("skills.toml")
#let info = ""

#for skill in skills.skills {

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



