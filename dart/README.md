# Funding Rounds API - Dart/Flutter Client

Funding Rounds returns the SEC Form D notices that private companies and funds file when they raise money under Regulation D: offering size, amount sold, amount remaining, number of investors, minimum investment, securities offered, exemptions claimed, industry and date of first sale, with the issuer's address and filing history. Search by company name or look up by SEC CIK.

[![pub package](https://img.shields.io/pub/v/apiverve_fundingrounds.svg)](https://pub.dev/packages/apiverve_fundingrounds)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Funding Rounds API](https://apiverve.com/marketplace/fundingrounds?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_fundingrounds: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_fundingrounds/apiverve_fundingrounds.dart';

void main() async {
  final client = FundingroundsClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'cik': '1570843'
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
    "cik": 1570843,
    "name": "Greenbriar Sustainable Living Inc.",
    "previousNames": [
      "Greenbriar Capital Corp."
    ],
    "entityType": "Corporation",
    "jurisdictionOfIncorporation": "BRITISH COLUMBIA, CANADA",
    "yearOfIncorporation": null,
    "incorporatedWithinFiveYears": false,
    "address": {
      "street1": "632 FOSTER AVENUE",
      "street2": null,
      "city": "COQUITLAM",
      "stateOrCountry": "A1",
      "stateOrCountryName": "BRITISH COLUMBIA, CANADA",
      "zipCode": "V3J 2L7"
    },
    "phone": "949-903-5906",
    "industryGroup": "Other Real Estate",
    "filingCount": 8,
    "firstFilingDate": "2013-03-01",
    "latestFilingDate": "2024-01-18",
    "filings": [
      {
        "accessionNumber": "0001183740-24-000007",
        "filingDate": "2024-01-18",
        "formType": "D",
        "isAmendment": false,
        "previousAccessionNumber": null,
        "industryGroup": "Other Real Estate",
        "investmentFundType": null,
        "revenueRange": "Decline to Disclose",
        "netAssetValueRange": null,
        "securitiesOffered": [
          "equity",
          "debt",
          "optionWarrant",
          "securityToBeAcquired",
          "other"
        ],
        "otherSecurityDescription": "\"Unit, consisted of US$3M unsecured convertible debenture (\"\"Debenture\"\") at interest of 12%/annum, convertible into common shares at C$1.25/share on or before maturity on Jan 11, 2027 and 900,000 share purchase warrants (\"\"Warrants\"\").\"",
        "federalExemptions": [
          "06b"
        ],
        "dateOfFirstSale": "2024-01-11",
        "firstSaleYetToOccur": false,
        "moreThanOneYear": true,
        "isBusinessCombination": false,
        "totalOfferingAmount": 3864000,
        "offeringAmountIndefinite": false,
        "totalAmountSold": 3000000,
        "totalRemaining": 864000,
        "minimumInvestment": 0,
        "investorCount": 1,
        "hasNonAccreditedInvestors": false,
        "nonAccreditedInvestorCount": null,
        "salesCommissions": 0,
        "findersFees": 0,
        "grossProceedsToInsiders": 0,
        "relatedPersons": [
          {
            "name": "J. Michael Boyd",
            "relationships": [
              "Director"
            ],
            "clarification": null
          },
          {
            "name": "Christopher M. Harvey",
            "relationships": [
              "Director"
            ],
            "clarification": null
          },
          {
            "name": "Jeffrey J. Ciachurski",
            "relationships": [
              "Executive Officer",
              "Director"
            ],
            "clarification": "CEO"
          },
          {
            "name": "Anthony J. Balic",
            "relationships": [
              "Executive Officer"
            ],
            "clarification": "CFO"
          },
          {
            "name": "Clifford M. Webb",
            "relationships": [
              "Executive Officer",
              "Director"
            ],
            "clarification": "President"
          },
          {
            "name": "Daniel M. Kunz",
            "relationships": [
              "Executive Officer",
              "Director"
            ],
            "clarification": "Chairman"
          },
          {
            "name": "William J. Sutherland",
            "relationships": [
              "Director"
            ],
            "clarification": null
          }
        ],
        "salesRecipients": [],
        "coIssuers": [],
        "filingUrl": "https://www.sec.gov/Archives/edgar/data/1570843/000118374024000007/"
      }
    ],
    "filingsReturned": 1,
    "dataThrough": "2026-09-30"
  }
}
```

## API Reference

- **API Home:** [Funding Rounds API](https://apiverve.com/marketplace/fundingrounds?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/fundingrounds](https://docs.apiverve.com/ref/fundingrounds?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
