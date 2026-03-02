#set page(margin: (x: 1.5cm, y: 1.5cm),)
#set text(font: "New Computer Modern",size: 10pt,lang: "ru")

// Функция для создания разделов с заголовком на рамке
#let section(title, body) = {
  block(
    width: 100%,
    stroke: 0.5pt + black,
    inset: 10pt,
    radius: 0pt,
    stack(
      dir: ttb,
      spacing: 8pt,
      place(
        top + left,
        dx: 10pt,
        dy: -16pt,
        rect(fill: white, inset: (x: 5pt))[
          #text(size: 9pt, weight: "bold")[
            #upper(title)
          ]
        ]
      ),
      body
    )
  )
  v(5pt)
}

// Универсальная функция для записи опыта работы или обучения
#let cv-entry(
  date: "",
  title: "",
  subtitle: "",
  location: "",
  body
) = {
  grid(
    columns: (80pt, 1fr),
    column-gutter: 15pt,
    row-gutter: 8pt,
    text(size: 9pt)[#date],
    stack(
      spacing: 4pt,
      text(weight: "bold")[#title],
      if subtitle != "" or location != "" {
        text(weight: "bold")[#subtitle #h(1fr) #location]
      },
      text(size: 9pt)[#body]
    )
  )
}

// Заголовочный блок (Header)
#block(
  width: 100%,
  stroke: 0.5pt + black,
  inset: 12pt,
  [
    #text(size: 18pt, weight: "bold")[Andrey Dyakov]
    #v(4pt)
    #text(size: 9pt)[
      russian #sym.bullet 1987-11-09
      Jardim dos Malmequeres 1 #sym.bullet +351913436987
      andre.berloga\@gmail.com #sym.bullet
      #link("https://www.linkedin.com/in/andredyakov/")[linkedin.com/in/andredyakov]
      Engineer
    ]
  ]
)

#v(5pt)

#section("OBJETIVO")[
  #text(size: 9pt)[
    Lab Technician (Physical Computing, Immersive Technologies, Game Design, IoT-related research and education support)
  ]
]

#section("EXPERIÊNCIA")[
  #cv-entry(
    date: "Out 2022 - Atualmente",
    title: "Freelancer - Self Employed",
    subtitle: "3D Motion Designer / Animator / Creative Technologist",
    location: "Lisbon, Portugal",
    [
      - Developed interactive learning materials for educational courses using 3D animations, AI-generated assets, and physical computing principles.
      - Created custom CAD models, props, and assets for game development and immersive tech prototypes (Blender, Unreal Engine).
      - Collaborated on TV ads, anamorphic billboard commercials, and marketplace product animations.
      - Automated document management processes for small companies.
    ]
  )

  #v(8pt)

  #cv-entry(
    date: "Fev 2022 - Set 2022",
    title: "Application Developer (Internship)",
    subtitle: "Instituto Superior Técnico",
    location: "Lisbon, Portugal",
    [
      - Developed AR/VR educational prototypes using Unity and Unreal Engine.
      - Designed and implemented IoT data pipelines for building automation.
    ]
  )

  #v(8pt)

  #cv-entry(
    date: "Jan 2020 - Jan 2022",
    title: "Electrical and Electronics Engineer",
    subtitle: "Proef",
    location: "Lisbon, Portugal",
    [
      - Developed and tested electronic circuits and PCB designs.
      - Programmed microcontrollers (Arduino, ESP32, STM32) for IoT applications.
      - Collaborated with cross-functional teams to deliver industrial automation solutions.
    ]
  )

  #v(8pt)

  #cv-entry(
    date: "Jan 2017 - Dec 2019",
    title: "Freelancer - Self Employed",
    subtitle: "Electronics Repair Technician",
    location: "Moscow, Russia",
    [
      - Repaired consumer electronics, including smartphones, laptops, and home appliances.
      - Performed component-level debugging and micro-soldering.
    ]
  )
]

#section("FORMAÇÃO")[
  #cv-entry(
    date: "2020 - 2022",
    title: "Master's in Electrical and Electronics Engineering",
    subtitle: "Instituto Superior Técnico",
    location: "Lisbon, Portugal",
    [
      - Specialization in Embedded Systems and IoT
      - Thesis: "Smart Building Energy Management System using ML"
    ]
  )

  #v(8pt)

  #cv-entry(
    date: "2016 - 2020",
    title: "Bachelor's in Electronics and Communications",
    subtitle: "Moscow State Technical University of St. Peter the Great",
    location: "Moscow, Russia",
    [
      - Focus on microelectronics and telecommunication systems
    ]
  )
]

#section("COMPETÊNCIAS")[
  #text(size: 9pt)[
    - Programming: Python, C/C++, JavaScript, Arduino, MATLAB
    - 3D Modeling & Animation: Blender, Unreal Engine, Unity
    - Electronics: PCB Design, Microcontrollers, Sensors, Soldering
    - Tools: Git, Docker, AWS IoT, Node-RED
    - Languages: Russian (Native), English (C1), Portuguese (B2)
  ]
]

#section("CERTIFICADOS")[
  #cv-entry(
    date: "2023",
    title: "AWS IoT Core Essentials",
    subtitle: "",
    location: "",
    [Amazon Web Services]
  )

  #v(8pt)

  #cv-entry(
    date: "2022",
    title: "Meta AR Developer Certificate",
    subtitle: "",
    location: "",
    [Meta]
  )
]
