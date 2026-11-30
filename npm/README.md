# Funding Rounds API

Funding Rounds returns the SEC Form D notices that private companies and funds file when they raise money under Regulation D: offering size, amount sold, amount remaining, number of investors, minimum investment, securities offered, exemptions claimed, industry and date of first sale, with the issuer's address and filing history. Search by company name or look up by SEC CIK.

[![npm version](https://img.shields.io/npm/v/@apiverve/fundingrounds.svg)](https://www.npmjs.com/package/@apiverve/fundingrounds)

This is a JavaScript wrapper for the [Funding Rounds API](https://apiverve.com/marketplace/fundingrounds?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/fundingrounds
```

Using yarn:
```shell
yarn add @apiverve/fundingrounds
```

---

## Configuration

Before using the Funding Rounds API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Funding Rounds API documentation is found here: [https://docs.apiverve.com/ref/fundingrounds](https://docs.apiverve.com/ref/fundingrounds?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const fundingroundsAPI = require('@apiverve/fundingrounds');
const api = new fundingroundsAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  cik: "1570843"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  cik: "1570843"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  cik: "1570843"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
