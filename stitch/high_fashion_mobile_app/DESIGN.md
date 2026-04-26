---
name: High-Fashion Mobile App
colors:
  surface: '#fcf8fa'
  surface-dim: '#dcd9db'
  surface-bright: '#fcf8fa'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f6f3f5'
  surface-container: '#f0edef'
  surface-container-high: '#eae7e9'
  surface-container-highest: '#e4e2e4'
  on-surface: '#1b1b1d'
  on-surface-variant: '#45464d'
  inverse-surface: '#303032'
  inverse-on-surface: '#f3f0f2'
  outline: '#76777d'
  outline-variant: '#c6c6cd'
  surface-tint: '#565e74'
  primary: '#000000'
  on-primary: '#ffffff'
  primary-container: '#131b2e'
  on-primary-container: '#7c839b'
  inverse-primary: '#bec6e0'
  secondary: '#5c5f61'
  on-secondary: '#ffffff'
  secondary-container: '#e0e3e5'
  on-secondary-container: '#626567'
  tertiary: '#000000'
  on-tertiary: '#ffffff'
  tertiary-container: '#161c22'
  on-tertiary-container: '#7e848c'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dae2fd'
  primary-fixed-dim: '#bec6e0'
  on-primary-fixed: '#131b2e'
  on-primary-fixed-variant: '#3f465c'
  secondary-fixed: '#e0e3e5'
  secondary-fixed-dim: '#c4c7c9'
  on-secondary-fixed: '#191c1e'
  on-secondary-fixed-variant: '#444749'
  tertiary-fixed: '#dde3eb'
  tertiary-fixed-dim: '#c1c7cf'
  on-tertiary-fixed: '#161c22'
  on-tertiary-fixed-variant: '#41474e'
  background: '#fcf8fa'
  on-background: '#1b1b1d'
  surface-variant: '#e4e2e4'
typography:
  h1:
    fontFamily: Epilogue
    fontSize: 36px
    fontWeight: '700'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  h2:
    fontFamily: Epilogue
    fontSize: 28px
    fontWeight: '700'
    lineHeight: '1.2'
  h3:
    fontFamily: Epilogue
    fontSize: 22px
    fontWeight: '600'
    lineHeight: '1.3'
  body-lg:
    fontFamily: Manrope
    fontSize: 18px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Manrope
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.5'
  label-md:
    fontFamily: Manrope
    fontSize: 14px
    fontWeight: '600'
    lineHeight: '1.2'
  caption:
    fontFamily: Manrope
    fontSize: 12px
    fontWeight: '500'
    lineHeight: '1.4'
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  section: 48px
  container_padding: 20px
---

## Brand & Style

The brand personality of this design system is **Trendy, Professional, and High-End**. It is tailored for a discerning audience that values editorial-quality curation and a seamless, premium shopping experience. 

The aesthetic direction combines **Minimalism** with **Glassmorphism**. By leaning into heavy whitespace and a restricted color palette, the interface allows high-quality product photography to remain the focal point. Glassmorphism is utilized strategically for overlays, navigation bars, and floating action buttons to provide a sense of depth and modernity without cluttering the visual field. The result is a sophisticated digital environment that mirrors the experience of a luxury boutique.

## Colors

This design system utilizes a palette rooted in deep, authoritative tones contrasted against crisp, airy neutrals. 

*   **Primary:** A deep charcoal/navy (#0F172A) used for high-impact elements, primary buttons, and core branding.
*   **Secondary/Background:** A combination of pure white (#FFFFFF) for cards and light gray (#F8FAFC) for page backgrounds to create subtle differentiation.
*   **Accent:** A sophisticated burnt orange/red (#C2410C) is used sparingly for urgency (e.g., Flash Sale) or interactive highlights. A metallic Gold (#D4AF37) may be used for premium membership tiers or loyalty rewards.
*   **System:** Functional grays handle borders and disabled states, ensuring the interface remains clean and undistracted.

## Typography

The typography strategy relies on high-contrast pairings to evoke an editorial feel. 

**Epilogue** is selected for headlines. Its geometric and distinctive personality provides the "high-fashion" edge required for landing pages and product titles. Tight letter spacing on large headings mimics professional lookbooks.

**Manrope** serves as the primary typeface for body text and functional labels. Its refined and balanced proportions ensure maximum readability during long browsing sessions. For price tags and "Flash Sale" banners, labels should use a semi-bold weight and slight uppercase tracking to maintain a professional, structured appearance.

## Layout & Spacing

This design system uses a **Fluid Grid** model specifically optimized for mobile devices. The rhythm is governed by an 8px spacing scale, though generous whitespace is prioritized over density to maintain a "Premium" brand feel.

*   **Margins:** Standard horizontal padding is set to 20px to prevent content from touching the screen edges while maximizing real estate.
*   **Gutter:** A consistent 16px gutter is used between product cards in a dual-column layout.
*   **Sectioning:** Large 48px vertical gaps are used to separate distinct content blocks (e.g., Hero to New Arrivals) to allow the eye to rest and focus on imagery.

## Elevation & Depth

Hierarchy in this design system is achieved through **Glassmorphism** and soft **Ambient Shadows**.

1.  **The Base Layer:** Solid secondary gray (#F8FAFC) background.
2.  **The Object Layer:** White cards (#FFFFFF) with a very soft, diffused shadow (0px 10px 30px rgba(0,0,0, 0.04)) to create a subtle lift.
3.  **The Overlay Layer:** Bottom navigation bars and floating headers utilize a backdrop blur (20px-30px) with a semi-transparent white fill (opacity 70-80%). This creates a frosted-glass effect that feels lightweight and high-tech.
4.  **The Interaction Layer:** Critical buttons use the primary charcoal color to sit at the highest perceived elevation through color weight rather than shadow depth.

## Shapes

The shape language is defined by **pronounced, soft curves** that contrast with the sharp, high-fashion typography. 

Standard components like buttons and product cards use a 20px radius, while larger containers (like the search bar or lifestyle cards) may scale up to 30px. This "rounded" approach makes the app feel approachable and modern. Circular elements are reserved exclusively for profile icons and status indicators to maintain a consistent geometric hierarchy.

## Components

### Buttons
Primary buttons are charcoal with white text, featuring 24px rounded corners and a height of 56px for touch accessibility. Secondary buttons use a glassmorphism effect or a light gray stroke with charcoal text.

### Cards
Product cards should have no visible border, relying instead on the soft ambient shadow. Images must occupy 70-80% of the card area. Text details (Brand, Title, Price) should be left-aligned with generous bottom padding.

### Input Fields
Search bars and text inputs should be secondary gray (#F8FAFC) with a 24px radius. Icons within inputs must be minimalist line-art (1.5px stroke weight).

### Navigation
The bottom navigation bar uses a glassmorphism blur. Active states are indicated by the primary charcoal color, while inactive states are a medium gray. No labels are used in the navigation bar to maintain a minimalist aesthetic.

### Tags & Chips
"Flash Sale" or "New" tags are small, high-contrast pills. Use the accent red (#C2410C) for sales and charcoal for categories. Typography within tags is always `label-md` for clarity.