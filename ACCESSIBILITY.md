# Accessibility Implementation Report - SessizDeprem

SessizDeprem is built with an "Accessibility-First" mindset, focusing on the unique needs of the hearing-impaired community during high-stress emergency situations.

## 1. Visual Accessibility
- **High Contrast Theme:** Implemented in [theme.dart](file:///c:/Users/AHENK/Documents/trae_projects/finale_dogru_2_mobil/lib/core/utils/theme.dart). We use a black background with yellow primary text/icons (contrast ratio > 7:1) to ensure visibility in low light or for users with visual impairments.
- **Flashing Alerts:** The [alert_overlay.dart](file:///c:/Users/AHENK/Documents/trae_projects/finale_dogru_2_mobil/lib/presentation/widgets/alert_overlay.dart) uses an `AnimationController` to pulse the screen color between red and transparent. This serves as a visual "siren" that is impossible to miss even if the phone is not being held.
- **Dynamic Sizing:** All text uses relative sizing, respecting the user's system font settings.

## 2. Haptic Accessibility
- **Custom Vibration Patterns:** Located in [vibration_service.dart](file:///c:/Users/AHENK/Documents/trae_projects/finale_dogru_2_mobil/lib/core/utils/vibration_service.dart). Unlike standard notification buzzes, we use a distinct, high-intensity Morse-coded pattern (Long-Short-Long) to signal an earthquake. This helps users distinguish life-threatening alerts from social media notifications.

## 3. Semantic Structure
- **Semantics Widgets:** Used throughout the app. For example, in [home_screen.dart](file:///c:/Users/AHENK/Documents/trae_projects/finale_dogru_2_mobil/lib/presentation/screens/home_screen.dart), each earthquake list item is wrapped in a `Semantics` widget that provides a full descriptive summary for screen readers.
- **Touch Targets:** All interactive elements, including the "GÜVENDEYİM" button in [alert_overlay.dart](file:///c:/Users/AHENK/Documents/trae_projects/finale_dogru_2_mobil/lib/presentation/widgets/alert_overlay.dart), have a minimum height of 60-80dp, exceeding the WCAG 48dp standard.

## 4. Multi-Sensory Redundancy
- Every critical piece of information is conveyed through at least two channels:
    - **Earthquake Alert:** Vibration + Flashing Light + Large Text.
    - **Safety Instructions:** Visual Icons + Large Text Labels.
    - **System Status:** Iconography + Semantic Text.
