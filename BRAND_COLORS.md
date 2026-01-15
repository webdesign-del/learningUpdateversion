# Brand Background Color Guidelines

| Use Case                    | Preferred Background Colors                                                                                     | Notes                          |
| --------------------------- | -------------------------------------------------------------------------------------------------------------- | ------------------------------ |
| **Banners / Hero Sections** | ✅ White (`#FFFFFF`)  <br> ✅ Light Grey (`#F9F9F9`) <br> ✅ Brand Pink (`#d45276`) <br> ✅ Brand Blue (`#3e73b9`) | For contrast and clarity       |
| **Text Overlays**           | White or black backgrounds preferred with full-color logos                                                      | Ensures readability            |
| **Imagery Background**      | Natural light tones (non-clinical)                                                                             | Avoid cold/clinical blue tones |

## CSS Variables

```
:root {
    --brand-pink: #d45276;
    --brand-blue: #3e73b9;
    --bg-light-grey: #F9F9F9;
    --bg-white: #FFFFFF;
}
```

## Example CSS Classes

```
.bg-banner-white { background-color: var(--bg-white) !important; }
.bg-banner-light-grey { background-color: var(--bg-light-grey) !important; }
.bg-banner-pink { background-color: var(--brand-pink) !important; }
.bg-banner-blue { background-color: var(--brand-blue) !important; }
.bg-text-overlay-white { background-color: var(--bg-white) !important; }
.bg-text-overlay-black { background-color: #000000 !important; }
.bg-imagery-natural { background-color: var(--bg-light-grey) !important; }
```

> **Tip:** Use these classes and variables to maintain brand consistency and accessibility across your site. 