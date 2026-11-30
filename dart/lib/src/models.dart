/// Response models for the Funding Rounds API.

/// API Response wrapper.
class FundingroundsResponse {
  final String status;
  final dynamic error;
  final FundingroundsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  FundingroundsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory FundingroundsResponse.fromJson(Map<String, dynamic> json) => FundingroundsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? FundingroundsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Funding Rounds API.

class FundingroundsData {
  num? cik;
  String? name;
  List<String>? previousNames;
  String? entityType;
  String? jurisdictionOfIncorporation;
  dynamic yearOfIncorporation;
  bool? incorporatedWithinFiveYears;
  FundingroundsDataAddress? address;
  String? phone;
  String? industryGroup;
  num? filingCount;
  String? firstFilingDate;
  String? latestFilingDate;
  List<FundingroundsDataFilingsItem>? filings;
  num? filingsReturned;
  String? dataThrough;

  FundingroundsData({
    this.cik,
    this.name,
    this.previousNames,
    this.entityType,
    this.jurisdictionOfIncorporation,
    this.yearOfIncorporation,
    this.incorporatedWithinFiveYears,
    this.address,
    this.phone,
    this.industryGroup,
    this.filingCount,
    this.firstFilingDate,
    this.latestFilingDate,
    this.filings,
    this.filingsReturned,
    this.dataThrough,
  });

  factory FundingroundsData.fromJson(Map<String, dynamic> json) => FundingroundsData(
      cik: json['cik'],
      name: json['name'],
      previousNames: (json['previousNames'] as List?)?.cast<String>(),
      entityType: json['entityType'],
      jurisdictionOfIncorporation: json['jurisdictionOfIncorporation'],
      yearOfIncorporation: json['yearOfIncorporation'],
      incorporatedWithinFiveYears: json['incorporatedWithinFiveYears'],
      address: json['address'] != null ? FundingroundsDataAddress.fromJson(json['address']) : null,
      phone: json['phone'],
      industryGroup: json['industryGroup'],
      filingCount: json['filingCount'],
      firstFilingDate: json['firstFilingDate'],
      latestFilingDate: json['latestFilingDate'],
      filings: (json['filings'] as List?)?.map((e) => FundingroundsDataFilingsItem.fromJson(e)).toList(),
      filingsReturned: json['filingsReturned'],
      dataThrough: json['dataThrough'],
    );
}

class FundingroundsDataAddress {
  String? street1;
  dynamic street2;
  String? city;
  String? stateOrCountry;
  String? stateOrCountryName;
  String? zipCode;

  FundingroundsDataAddress({
    this.street1,
    this.street2,
    this.city,
    this.stateOrCountry,
    this.stateOrCountryName,
    this.zipCode,
  });

  factory FundingroundsDataAddress.fromJson(Map<String, dynamic> json) => FundingroundsDataAddress(
      street1: json['street1'],
      street2: json['street2'],
      city: json['city'],
      stateOrCountry: json['stateOrCountry'],
      stateOrCountryName: json['stateOrCountryName'],
      zipCode: json['zipCode'],
    );
}

class FundingroundsDataFilingsItem {
  String? accessionNumber;
  String? filingDate;
  String? formType;
  bool? isAmendment;
  dynamic previousAccessionNumber;
  String? industryGroup;
  dynamic investmentFundType;
  String? revenueRange;
  dynamic netAssetValueRange;
  List<String>? securitiesOffered;
  String? otherSecurityDescription;
  List<String>? federalExemptions;
  String? dateOfFirstSale;
  bool? firstSaleYetToOccur;
  bool? moreThanOneYear;
  bool? isBusinessCombination;
  num? totalOfferingAmount;
  bool? offeringAmountIndefinite;
  num? totalAmountSold;
  num? totalRemaining;
  num? minimumInvestment;
  num? investorCount;
  bool? hasNonAccreditedInvestors;
  dynamic nonAccreditedInvestorCount;
  num? salesCommissions;
  num? findersFees;
  num? grossProceedsToInsiders;
  List<FundingroundsDataFilingsItemRelatedpersonsItem>? relatedPersons;
  List<dynamic>? salesRecipients;
  List<dynamic>? coIssuers;
  String? filingUrl;

  FundingroundsDataFilingsItem({
    this.accessionNumber,
    this.filingDate,
    this.formType,
    this.isAmendment,
    this.previousAccessionNumber,
    this.industryGroup,
    this.investmentFundType,
    this.revenueRange,
    this.netAssetValueRange,
    this.securitiesOffered,
    this.otherSecurityDescription,
    this.federalExemptions,
    this.dateOfFirstSale,
    this.firstSaleYetToOccur,
    this.moreThanOneYear,
    this.isBusinessCombination,
    this.totalOfferingAmount,
    this.offeringAmountIndefinite,
    this.totalAmountSold,
    this.totalRemaining,
    this.minimumInvestment,
    this.investorCount,
    this.hasNonAccreditedInvestors,
    this.nonAccreditedInvestorCount,
    this.salesCommissions,
    this.findersFees,
    this.grossProceedsToInsiders,
    this.relatedPersons,
    this.salesRecipients,
    this.coIssuers,
    this.filingUrl,
  });

  factory FundingroundsDataFilingsItem.fromJson(Map<String, dynamic> json) => FundingroundsDataFilingsItem(
      accessionNumber: json['accessionNumber'],
      filingDate: json['filingDate'],
      formType: json['formType'],
      isAmendment: json['isAmendment'],
      previousAccessionNumber: json['previousAccessionNumber'],
      industryGroup: json['industryGroup'],
      investmentFundType: json['investmentFundType'],
      revenueRange: json['revenueRange'],
      netAssetValueRange: json['netAssetValueRange'],
      securitiesOffered: (json['securitiesOffered'] as List?)?.cast<String>(),
      otherSecurityDescription: json['otherSecurityDescription'],
      federalExemptions: (json['federalExemptions'] as List?)?.cast<String>(),
      dateOfFirstSale: json['dateOfFirstSale'],
      firstSaleYetToOccur: json['firstSaleYetToOccur'],
      moreThanOneYear: json['moreThanOneYear'],
      isBusinessCombination: json['isBusinessCombination'],
      totalOfferingAmount: json['totalOfferingAmount'],
      offeringAmountIndefinite: json['offeringAmountIndefinite'],
      totalAmountSold: json['totalAmountSold'],
      totalRemaining: json['totalRemaining'],
      minimumInvestment: json['minimumInvestment'],
      investorCount: json['investorCount'],
      hasNonAccreditedInvestors: json['hasNonAccreditedInvestors'],
      nonAccreditedInvestorCount: json['nonAccreditedInvestorCount'],
      salesCommissions: json['salesCommissions'],
      findersFees: json['findersFees'],
      grossProceedsToInsiders: json['grossProceedsToInsiders'],
      relatedPersons: (json['relatedPersons'] as List?)?.map((e) => FundingroundsDataFilingsItemRelatedpersonsItem.fromJson(e)).toList(),
      salesRecipients: (json['salesRecipients'] as List?)?.cast<dynamic>(),
      coIssuers: (json['coIssuers'] as List?)?.cast<dynamic>(),
      filingUrl: json['filingUrl'],
    );
}

class FundingroundsDataFilingsItemRelatedpersonsItem {
  String? name;
  List<String>? relationships;
  dynamic clarification;

  FundingroundsDataFilingsItemRelatedpersonsItem({
    this.name,
    this.relationships,
    this.clarification,
  });

  factory FundingroundsDataFilingsItemRelatedpersonsItem.fromJson(Map<String, dynamic> json) => FundingroundsDataFilingsItemRelatedpersonsItem(
      name: json['name'],
      relationships: (json['relationships'] as List?)?.cast<String>(),
      clarification: json['clarification'],
    );
}

class FundingroundsRequest {
  String? cik;

  FundingroundsRequest({
    this.cik,
  });

  Map<String, dynamic> toJson() => {
      if (cik != null) 'cik': cik,
    };
}
