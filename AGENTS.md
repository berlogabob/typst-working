# AGENTS.md - Typst Project Guidelines

## Project Overview

This is a **Typst typesetting system** project containing:
- CV templates (`CV.typ`, `CV copy.typ`)
- Report/Project templates with chapter-based color themes
- Noto Sans fonts for typography

Typst is a markup-based typesetting system - not a traditional programming language, but it uses functions, modules, and has a type system.

---

## Build Commands

### Compile a Typst document

```bash
typst compile <file.typ>
typst watch <file.typ>      # Watch mode for development
typst compile CV.typ        # Compile CV
typst compile Project02-Plan.typ
```

### Using Typst CLI (via npx or local installation)

```bash
npx typst compile CV.typ
# Or install typst CLI first: cargo install typst
```

---

## Code Style Guidelines

### General Principles

1. **Use clean, idiomatic Typst code** - Follow modern Typst patterns
2. **Modularize with functions** - Create reusable components
3. **Leverage the type system** - Use type-safe patterns where possible
4. **Use show rules** - For consistent styling across documents

### Formatting

- Use 2 spaces for indentation
- Put spaces around operators: `#(a + b)` not `#(a+b)`
- Use trailing commas in function arguments for readability
- Break long lines at logical points (max ~80 chars ideal)

### Imports and Modules

```typst
// Import from standard library
#import "@preview/cetz:0.3.1"

// Local module import
#import "template.typ": report_page, chapter_themes
```

### Naming Conventions

- **Functions**: `camelCase` (e.g., `reportPage`, `createGradient`)
- **Variables**: `camelCase` or `snake_case` (e.g., `pageNum`, `grad_start`)
- **Constants/Fields**: `camelCase` (e.g., `chapterThemes`, `accentColor`)
- **Files**: `kebab-case.typ` (e.g., `cv-template.typ`)

### Functions and Parameters

```typst
// Preferred: Named parameters with defaults
#let report_page(
  section_num: "1",
  title: "Title",
  category: "PROJECT",
  page_num: "1",
  theme: none,
  body
) = { ... }

// Usage
#show: report_page.with(
  section_num: "3.1",
  title: "My Section",
  theme: chapter_themes.at("3")
)
```

### Error Handling

- Use Typst's built-in `assert` for validation
- Provide meaningful error messages
- Use `panic()` sparingly for truly unrecoverable errors

### Color Themes (Project Template)

```typst
#let chapter_themes = (
  "3": (
    grad_start: rgb("#2F80ED"),
    grad_end: rgb("#9B51E0"),
    accent: rgb("#33A1C9"),
    page_bg: rgb("#A5C7F3")
  ),
  // Add more themes as needed
)
```

### Typography Guidelines

- Use semantic text styles: `strong()`, `emph()`, `underline()`
- Define consistent font families in global settings
- Use Typst's measurement units: `pt`, `em`, `mm`, `cm`

```typst
#set text(font: "Noto Sans", size: 10.5pt, fill: rgb("#333333"))
#set page(paper: "a4", margin: (x: 40pt, y: 50pt))
```

### Layout Patterns

- Use `block()`, `box()`, `grid()`, `stack()` for layouts
- Leverage `place()` for absolute positioning
- Use `move()` for offsets

### Show Rules

```typst
// Apply consistent heading styles
#show heading: it => [
  #set text(size: 14pt, weight: "bold")
  #it
]

// Apply styles to all emphasis
#show emph: it => text(fill: blue, style: "italic")[#it]
```

---

## Project Structure

```
/typs
├── CV.typ                  # Main CV template
├── CV copy.typ             # CV variant
├── Project02-Plan.typ      # Project plan document
├── template_and_instructions.md  # Template system documentation
├── template.md             # Simple template reference
├── agents/
│   └── designer.md         # Designer agent definition
└── fonts/
    └── README.txt          # Font licensing info
```

---

## Agent Context

### Designer Agent

See `agents/designer.md` for the designer agent role definition. This project is primarily worked on by Typst design specialists.

### Typst Resources

- Documentation: https://typst.app/docs/
- Use official Typst functions and syntax
- Stay current with Typst best practices

---

## Best Practices Summary

1. Keep functions focused and single-purpose
2. Use type hints in function parameters
3. Leverage `show` rules for consistent styling
4. Define color/theme dictionaries for maintainability
5. Use `+=` for array concatenation
6. Test compiled output visually after changes
7. Use variable fonts (Noto Sans) when possible
