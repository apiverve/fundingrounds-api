declare module '@apiverve/fundingrounds' {
  export interface fundingroundsOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface fundingroundsResponse {
    status: string;
    error: string | null;
    data: FundingRoundsData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface FundingRoundsData {
      cik:                         number | null;
      name:                        null | string;
      previousNames:               (null | string)[];
      entityType:                  null | string;
      jurisdictionOfIncorporation: null | string;
      yearOfIncorporation:         null;
      incorporatedWithinFiveYears: boolean | null;
      address:                     Address;
      phone:                       null | string;
      industryGroup:               null | string;
      filingCount:                 number | null;
      firstFilingDate:             Date | null;
      latestFilingDate:            Date | null;
      filings:                     Filing[];
      filingsReturned:             number | null;
      dataThrough:                 Date | null;
  }
  
  interface Address {
      street1:            null | string;
      street2:            null;
      city:               null | string;
      stateOrCountry:     null | string;
      stateOrCountryName: null | string;
      zipCode:            null | string;
  }
  
  interface Filing {
      accessionNumber:            null | string;
      filingDate:                 Date | null;
      formType:                   null | string;
      isAmendment:                boolean | null;
      previousAccessionNumber:    null;
      industryGroup:              null | string;
      investmentFundType:         null;
      revenueRange:               null | string;
      netAssetValueRange:         null;
      securitiesOffered:          (null | string)[];
      otherSecurityDescription:   null | string;
      federalExemptions:          (null | string)[];
      dateOfFirstSale:            Date | null;
      firstSaleYetToOccur:        boolean | null;
      moreThanOneYear:            boolean | null;
      isBusinessCombination:      boolean | null;
      totalOfferingAmount:        number | null;
      offeringAmountIndefinite:   boolean | null;
      totalAmountSold:            number | null;
      totalRemaining:             number | null;
      minimumInvestment:          number | null;
      investorCount:              number | null;
      hasNonAccreditedInvestors:  boolean | null;
      nonAccreditedInvestorCount: null;
      salesCommissions:           number | null;
      findersFees:                number | null;
      grossProceedsToInsiders:    number | null;
      relatedPersons:             RelatedPerson[];
      salesRecipients:            any[];
      coIssuers:                  any[];
      filingURL:                  null | string;
  }
  
  interface RelatedPerson {
      name:          null | string;
      relationships: (Relationship | null)[];
      clarification: null | string;
  }
  
  enum Relationship {
      Director = "Director",
      ExecutiveOfficer = "Executive Officer",
  }

  export default class fundingroundsWrapper {
    constructor(options: fundingroundsOptions);

    execute(callback: (error: any, data: fundingroundsResponse | null) => void): Promise<fundingroundsResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: fundingroundsResponse | null) => void): Promise<fundingroundsResponse>;
    execute(query?: Record<string, any>): Promise<fundingroundsResponse>;
  }
}
