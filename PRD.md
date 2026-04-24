# Product Requirements Document (PRD) - SessizDeprem

## 1. Problem Definition
Türkiye is a high-seismic risk zone. While earthquake early warning systems and alert apps exist, they are primarily designed for hearing individuals, relying heavily on sirens and audio notifications. For the **3 million+ hearing-impaired individuals in Türkiye**, these alerts are often inaccessible or delayed, leading to critical loss of reaction time during an earthquake.

## 2. Evidence of Real Need
- **Accessibility Gap:** Current emergency apps (AFAD, Earthquake Network) use audio-first notification systems.
- **Vulnerability:** Deaf individuals may not notice initial low-frequency tremors or sirens while sleeping or focused on tasks.
- **Psychological Impact:** The fear of not being alerted during a disaster causes significant anxiety in the deaf community.

## 3. Solution
**SessizDeprem** is a mobile-first emergency application that converts seismic data into multi-sensory alerts (vibration, visual, haptic) specifically for the hearing-impaired. It uses a fusion of official AFAD API data and local device accelerometer sensors to ensure reliability even without a stable internet connection.

## 4. Competitor Analysis
| Feature | AFAD App | Earthquake Network | SessizDeprem |
| :--- | :--- | :--- | :--- |
| Audio Alerts | Yes | Yes | Yes (Optional) |
| Visual Alerts | Minimal | Basic | **High Contrast / Flashing** |
| Vibration Patterns | Standard | Standard | **Morse-coded / Continuous** |
| Offline Mode | Limited | No | **Full Offline Guide** |
| Sensor Fusion | No | Yes | **Yes (AFAD + Sensor)** |

## 5. User Stories
- **As a deaf user,** I want to receive a distinct vibration pattern when an earthquake is detected so that I can distinguish it from normal notifications.
- **As a user in a low-connectivity area,** I want my phone's sensors to detect tremors locally and alert me immediately without waiting for API data.
- **As a user,** I want to see clear, high-contrast visual instructions on what to do (e.g., "Çök-Kapan-Tutun") during the shaking.
- **As a user,** I want my safe contacts to be automatically notified of my location after the shaking stops.

## 6. MVP Scope
- **Real-time API Polling:** Fetch data from AFAD/Kandilli.
- **Accelerometer Monitoring:** Background service to detect sudden movements.
- **Emergency Alert UI:** Full-screen flashing red overlay with large text.
- **Vibration Service:** Continuous high-intensity vibration.
- **Offline Survival Guide:** Local storage of earthquake safety procedures.
- **Safe Contact:** SMS integration for emergency location sharing.

## 7. Technical Architecture
- **Framework:** Flutter (Clean Architecture)
- **State Management:** Provider
- **Local DB:** SQLite (for history and offline guides)
- **Sensors:** `sensors_plus` for accelerometer data.
- **Notifications:** `flutter_local_notifications` for high-priority alerts.

## 8. Accessibility Statement
SessizDeprem targets **WCAG 2.1 AA** compliance:
- **Visual:** Minimum contrast ratio 4.5:1, dynamic font sizing, flashing screen alerts.
- **Haptic:** Custom vibration patterns for different alert levels.
- **Interaction:** Minimum 48x48dp touch targets, semantic labels for screen readers.

## 9. Privacy & Security
- Location data is only used during an active alert and shared only with user-defined safe contacts.
- No personal data is sold or shared with third parties.

## 10. Future Roadmap
- **Community Mapping:** Visualizing safe zones on a map.
- **Bluetooth Mesh:** Communicating with nearby SessizDeprem users when cellular networks fail.
- **Wearable Integration:** Sending alerts to smartwatches for better haptic reach.
