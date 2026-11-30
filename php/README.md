# Funding Rounds API - PHP Package

Funding Rounds returns the SEC Form D notices that private companies and funds file when they raise money under Regulation D: offering size, amount sold, amount remaining, number of investors, minimum investment, securities offered, exemptions claimed, industry and date of first sale, with the issuer's address and filing history. Search by company name or look up by SEC CIK.

## Installation

Install via Composer:

```bash
composer require apiverve/fundingrounds
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Fundingrounds\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['cik' => '1570843']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Fundingrounds\Client;
use APIVerve\Fundingrounds\Exceptions\APIException;
use APIVerve\Fundingrounds\Exceptions\ValidationException;

try {
    $response = $client->execute(['cik' => '1570843']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/fundingrounds?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/fundingrounds?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/fundingrounds?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
