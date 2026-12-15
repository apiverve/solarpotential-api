# Solar Potential API - Dart/Flutter Client

Solar Potential calculates solar energy potential for any latitude and longitude coordinates. It returns average daily usable sunlight hours and optimal panel orientation, with paid plans adding yearly totals and cloud factors.

[![pub package](https://img.shields.io/pub/v/apiverve_solarpotential.svg)](https://pub.dev/packages/apiverve_solarpotential)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Solar Potential API](https://apiverve.com/marketplace/solarpotential?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_solarpotential: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_solarpotential/apiverve_solarpotential.dart';

void main() async {
  final client = SolarpotentialClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'lat': 37.7749,
      'lon': -122.4194
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "coordinates": {
      "latitude": 37.7749,
      "longitude": -122.4194
    },
    "usableHours": {
      "avgDailyUsableSunlightHours": 12.19,
      "yearlyUsableSunlightHoursRaw": 4448,
      "adjustedYearlyUsableSunlightHours": 1728
    },
    "bestDirection": "South",
    "cloudFactor": 0.39,
    "cloudFactorSource": "NASA POWER",
    "daylightHours": 12.19,
    "peakSunHours": 4.74,
    "annualIrradianceKWhPerM2": 1728,
    "monthlyPeakSunHours": [
      2.45,
      3.36,
      4.62,
      5.99,
      6.71,
      7.28,
      6.54,
      5.82,
      5.12,
      3.95,
      2.81,
      2.13
    ],
    "estimatedYieldKWhPerKWp": 1383,
    "optimalTiltDegrees": 32,
    "irradianceSource": "NASA POWER",
    "disclaimer": "This is a rough estimate based on coordinates and general climate patterns. For precise solar potential, consider local weather patterns, obstructions, and professional assessments."
  }
}
```

## API Reference

- **API Home:** [Solar Potential API](https://apiverve.com/marketplace/solarpotential?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/solarpotential](https://docs.apiverve.com/ref/solarpotential?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
