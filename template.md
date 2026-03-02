// --- ГЛОБАЛЬНЫЕ НАСТРОЙКИ ---

#set page(paper: "a4",margin: (x: 40pt, y: 50pt),)#set text(font: "Noto Sans",size: 10.5pt,fill: rgb("#333333"),lang: "ru")// --- ЦВЕТОВЫЕ СХЕМЫ ГЛАВ ---// Здесь вы можете задать уникальные наборы цветов для каждой из 10 глав.#let chapter_themes = ("1": (grad_start: rgb("#2F80ED"), // Начало градиента (синий)grad_end: rgb("#9B51E0"),   // Конец градиента (фиолетовый)accent: rgb("#33A1C9"),     // Цвет заголовка 1.1 и акцентов в текстеpage_bg: rgb("#A5C7F3")    // Цвет квадрата под номером страницы),"2": (grad_start: rgb("#eb3349"), // Например, красная тема для 2 главыgrad_end: rgb("#f45c43"),accent: rgb("#e74c3c"),page_bg: rgb("#ff9a9e")),"3": (grad_start: rgb("#11998e"), // Зеленая тема для 3 главыgrad_end: rgb("#38ef7d"),accent: rgb("#1b5e20"),page_bg: rgb("#c8e6c9")),// Добавьте остальные главы по аналогии до 10...)// --- ОСНОВНАЯ ФУНКЦИЯ ШАБЛОНА ---#let report_page(section_num: "1.1",title: "ЗАГОЛОВОК ГЛАВЫ",category: "PROJECT",page_num: "9",theme: none,body) = {// Выбор темы: если не задана, берем дефолтную (синюю)let t = if theme != none { theme } else {chapter_themes.at("1")}block(width: 100%, height: 100%, breakable: false)[// 1. Верхний колонтитул с градиентом#move(dy: -10pt)[#box(width: 100%,height: 32pt,fill: gradient.linear(t.grad_start, t.grad_end),inset: (right: 15pt),align(right + horizon, text(white, weight: "bold", tracking: 1.5pt, size: 9pt)[#category]))]#v(40pt)



// 2. Заголовок секции (Номер и Текст)
#pad(x: 40pt)[
  #text(fill: t.accent, size: 24pt, weight: "extrabold")[#section_num] \
  #v(-8pt)
  #text(fill: t.accent, size: 24pt, weight: "bold", tracking: -0.5pt)[#upper(title)]
  
  #v(30pt)

  // 3. Основной текст (Выравнивание и интерлиньяж)
  #set par(justify: true, leading: 0.8em)
  
  // Вспомогательная функция для выделения слов цветом главы
  #let highlight(content) = text(fill: t.accent, weight: "bold")[#content]
  
  #body
]

// 4. Номер страницы (Квадрат в углу)
#place(
  bottom + right,
  square(
    size: 36pt,
    fill: t.page_bg,
    align(center + horizon, text(white, weight: "bold", size: 16pt)[#page_num])
  )
)
]}


//--- ИНСТРУКЦИЯ ПО ПРИМЕНЕНИЮ ---
/*Чтобы создать страницу, используйте функцию ниже.Для смены цветовой схемы просто замените "1" на нужный номер главы в параметре theme.*/

#show: report_page.with(section_num: "1.1",title: "From Milestone 01 to Milestone 02",category: "PROJECT",page_num: "9",theme: chapter_themes.at("1"))
// Контент вашей страницы:В #underline[Milestone 01] проект был сосредоточен на Eco Pod — концепции умной парковки для велосипедов. Основное внимание уделялось выявлению потребностей пользователей и изучению возможностей подключенной инфраструктуры.#v(1em)В течение #underline[Milestone 02] проект превратился из концепции одиночного продукта в BiclaNet — системную платформу. Вместо проектирования одного фиксированного решения команда отдала приоритет общей цифровой основе.#v(1em)Таким образом, #underline[Milestone 02] сделал упор на прототипирование, исследование данных и раннюю логику системы, включая датчики IoT и компоненты машинного обучения.
