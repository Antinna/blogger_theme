# Changelog

## 6.0.0

- **Major API changes**: This release introduces breaking changes; code written for previous versions will not work with this update.
- Ongoing improvements and maintenance.
- **Flexible argument order** for DOM helpers: pass the children list or the attribute map first, such as `div([child])`, `div({'class': 'content'}, [child])`, or `div([child], {'class': 'content'})`. Reduced iterable component boilerplate: use `[]` for iterable components and `{}` for map arguments; declaration position no longer matters.

## 5.0.0

- **Fixed `BElse`** : Treat It like Void Element
- **Modular AMP HTML Support**: Separated the comprehensive AMP components catalogue into dedicated domain subfiles under `lib/src/amp/`:
  - `amp_core.dart`: Boilerplates, script engines, orientation observers, and custom web worker scripts (`AmpScript`).
  - `amp_media.dart`: Basic high-performance elements like `AmpImg`, `AmpVideo`, `AmpAudio`, and `AmpIframe`.
  - `amp_social.dart`: Extensive third-party media embeds (YouTube, Vimeo, SoundCloud, TikTok, Facebook, Twitter, Instagram, Pinterest) and social share plugins.
  - `amp_layout.dart`: Carousels (`AmpCarousel`, `AmpBaseCarousel`), sidebars, lightboxes, accordions, and scroll visual effects.
  - `amp_dynamic.dart`: Dynamic state management (`AmpState`), template lists (`AmpList`, `AmpMustache`), custom forms (`AmpForm`), A/B test experiments, and monetized ad banners.
  - `amp_story.dart`: Rich, immersive Web Story elements (`AmpStory`, `AmpStoryPage`, `AmpStoryGridLayer`, `AmpStoryBookend`) and engaging interactive widgets (quizzes, polls, sliders, and results).
- **Core Document Layout Helpers**: Added `AmpHtml`, `AmpCharset`, `AmpViewport`, `AmpCanonical` to automate valid document setup.
- **AMP-Blogger Integration Techniques**: Integrated instructions on utilizing `BAttr` blocks to override/reset top-level XML namespaces for strict validation.
- **Native Static Analysis Auditor (`AmpValidator`)**: Added a dynamic `AmpValidator` class to audit and analyze compiled layout templates against core AMP compliance rules.
- **Dynamic Tag Extension**: Added `CustomDomComponentExtension` on `String` resolving the long-standing TODO of arbitrary element generation (`'custom-tag'.tag(...)`).
- **Comprehensive Unit Testing**: Introduced a dedicated test suite with 13 validation blocks, establishing 100% compilation and rendering safety.

## [4.0.0]

- Due to Silly Mistake Authoe `Retraced` that version (Sorry)

## [3.0.0]

- Added Dart doc comments throughout the package.
- Added example demo entrypoint for theme generation.
- Added README with package guide and YouTube channel reference.
- Added support for extra Blogger, HTML and SVG tags.

## [2.0.0]

- Dart doc comments for improved code documentation.
- Minor basic issues and bug fixes.

## [1.0.0]

- Initial version.
