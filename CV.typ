#set page(
  margin: (x: 1.5cm, y: 1.5cm),
  paper: "a4",
)

#set text(
  font: ("Noto Serif"),
  size: 10.5pt, // Slightly larger for readability across 3 pages
  fill: rgb("#1a1a1a")
)

// --- Helper Functions ---
#let section_box(title, body) = {
  v(1.5em)
  grid(
    columns: (auto, 1fr),
    align: center + horizon,
    gutter: 10pt,
    text(weight: "bold", size: 9pt, upper(title)),
    line(length: 100%, stroke: 0.5pt)
  )
  v(0.6em)
  block(
    width: 100%,
    stroke: 0.5pt,
    inset: 15pt,
    breakable: true, 
    body
  )
}

#let exp_item(date, role, company, location, bullets) = {
  grid(
    columns: (1.2fr, 3.5fr),
    gutter: 20pt,
    text(size: 9.5pt, weight: "medium", date),
    stack(
      spacing: 0.6em,
      text(weight: "bold", size: 11.5pt, role),
      text(style: "italic", size: 10pt, company + " — " + location),
      list(..bullets, marker: [•], indent: 0.5em, body-indent: 0.6em)
    )
  )
}

// --- Header ---
#align(center)[
  #text(size: 28pt, weight: "bold")[Andrey Dyakov] \
  #v(6pt)
  #text(size: 10pt)[
    Lisbon, Portugal #sym.dot +351 913 436 987 #sym.dot #link("mailto:andre.berloga@gmail.com")[andre.berloga\@gmail.com] \
    #link("https://linkedin.com/in/andreyyakov/")[LinkedIn] #sym.dot #link("https://behance.net/andreyyakov")[Behance] #sym.dot #link("https://github.com/")[GitHub]
  ]
]

#section_box("Target Position: Lab Technician & Research Assistant")[
  Current Master’s student in Creative Computing & AI with over a decade of high-level engineering and R&D experience in *3D Modeling, Additive Manufacturing (Metal/Ceramic), and AI-integrated workflows*. I aim to leverage my background in industrial lab management and technical education to support IADE’s research infrastructure and student-led innovation.
]

#section_box("Professional Experience")[
  #stack(
    spacing: 2.2em,
    exp_item(
      "Oct 2022 – Present",
      "Creative Technologist & 3D Specialist",
      "Freelance / Self-Employed",
      "Lisbon, Portugal",
      (
        [*3D & Motion Design:* Developed high-fidelity animations for TV ads, marketplace product cards, and specialized anamorphic billboard commercials, focusing on physics-based motion and timing.],
        [*AI Research:* Built and maintained locally hosted Stable Diffusion environments to generate assets for interactive educational materials, bypassing cloud constraints.],
        [*Digital Prototyping:* Created parametric CAD models and assets for Game Dev using Blender (Geometry Nodes) and Unreal Engine.],
        [*Hardware Assembly:* Designed and assembled functional physical prototypes for creative tech installations, merging electronics with custom enclosures.],
        [*Operations:* Automated legacy document management processes for small businesses using custom scripts and cloud integration.]
      )
    ),

    exp_item(
      "Feb 2022 – Sep 2022",
      "Application Engineer",
      "Oerlikon AM",
      "Moscow, Russia",
      (
        [*Lab Commissioning:* Acted as the lead engineer for a newly established Additive Manufacturing facility; developed all internal documentation, maintenance logs, and safety protocols from scratch within 6 months.],
        [*Advanced Manufacturing:* Operated and maintained the Trumpf TruPrint 3000 (SLM); handled the full cycle from CAD iteration to 3D scanning and quality control of finished metal parts.],
        [*Project Management:* Managed the procurement of high-value consumables and coordinated a team of assistant engineers to minimize machine downtime.],
        [*IoT Integration:* Worked with internal departments to prototype real-time monitoring systems for industrial 3D printing equipment.]
      )
    ),

    exp_item(
      "Mar 2018 – Jan 2022",
      "Senior Engineer (Promoted 2019)",
      "Skoltech Institute of Science and Technology",
      "Moscow, Russia",
      (
        [*Facility Management:* Oversaw a diverse lab fleet including Trumpf TruPrint 1000, Insstek MX1000 (DED), 3DCeram Ceramaker 900, and 3D Systems ProJet 4500.],
        [*System Development:* Created and deployed a cloud-based laboratory equipment booking and material accounting system to improve research efficiency.],
        [*Educational Support:* Developed and digitized three complete learning courses for the laboratory; provided hands-on instruction to students and researchers on equipment operation.],
        [*Quality Assurance:* Conducted technical and economic analyses of the engineering group to optimize lab loading and resource allocation.],
        [*Compliance:* Enforced strict safety, fire, and industrial hygiene regulations for a multi-disciplinary student environment.]
      )
    ),

    exp_item(
      "Jan 2016 – Feb 2018",
      "Engineer-Researcher",
      "NRC Kurchatov Institute",
      "Moscow, Russia",
      (
        [*Pre-IoT Research:* Developed decentralized sensor networks for power efficiency and conducted biofuel research using algae cultures.],
        [*Mechanical Design:* Drafted and modeled complex laboratory stands and prototypes for electrochemical research.],
        [*Mentorship:* Supervised student project paths, assisting in the transition from theoretical research to physical laboratory prototypes.]
      )
    ),

    exp_item(
      "2014 – 2016",
      "Researcher",
      "All-Russia Thermal Engineering Institute (VTI)",
      "Moscow, Russia",
      (
        [*Industrial Prototyping:* Created experimental stands and devices for industrial coatings; conducted full start-up and adjustment works for implementation in production.],
        [*Energy Systems:* Collaborated with major entities like Rosatom and Inter RAO on technical documentation and CAD/CFD simulation for turbine blade maintenance.],
        [*Scientific Reporting:* Prepared technological and program documentation for the Ministry of Education and Science.]
      )
    )
  )
]

#section_box("Patents & Industrial Innovations")[
  #stack(
    spacing: 1.5em,
    [*Patent: Autonomous Gas-Separation Oxygen Cutting System* \ 
    Designed for the specialized disposal of nuclear submarine (atomic submarine) hulls. Managed the project from conceptual CAD modeling through to industrial implementation and patenting.],
    [*Patent: Semi-Automatic Turbine Blade Repair Equipment* \ 
    Designed and patented equipment for the industrial repair of steam turbine blades. Involved complex surface modeling to analyze maintainability and coating application.],
    [*Prototype Development:* Designed and built an autonomous gas-separation system used in high-stakes industrial environments for safe disposal of pressure vessels.]
  )]


#section_box("Education")[
  #exp_item("2025 – Present", "MSc in Creative Computing and AI", "IADE — Universidade Europeia", "Lisbon, Portugal", ([Focus on Generative AI, Physical Computing, and Immersive Environments.],))
  #exp_item("2007 – 2012", "Engineer Degree in Mechanical Engineering", "Moscow State Univ. of Food Production", "Moscow, Russia", ([Specialization in mechanical design, simulation, and manufacturing.],))
  #exp_item("2003 – 2007", "Technician Diploma", "Moscow Automobile College (AMO ZiL)", "Moscow, Russia", ([Fundamental training in mechanical systems and technical maintenance.],))
]

#section_box("Technical Competences")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    stack(spacing: 0.8em,
      [*Software:* Blender (Expert), Unreal Engine, Fusion 360, SolidWorks, nTopology, Materialise Magics, DaVinci Resolve.],
      [*AI:* Stable Diffusion (Local/ComfyUI), LLM integration, Generative Motion.]
    ),
    stack(spacing: 0.8em,
      [*Lab Skills:* Metal/Ceramic/Polymer AM, 3D Scanning (RangeVision), CNC (Pumotix), Laser Cutting, High-Voltage Safety.],
      [*Workflow:* Logseq, ERP Systems (Lab Booking), Git, Document Automation.]
    )
  )
]

#section_box("Languages")[
  #grid(
    columns: (1fr, 1fr, 1fr),
    [*English:* C1 Professional],
    [*Portuguese:* A2 Elementary],
    [*Russian:* Native]
  )
]

#section_box("Additional Information")[
  *Founder, Animation Project:* Producing educational content utilizing creative computing. \
  *Professional Drummer:* Over 200 live performances, emphasizing teamwork and disciplined practice. \
  *Technical Certifications:* Visual inspection of welded seams, pressure vessel safety, and high-voltage laboratory protocols.
]
