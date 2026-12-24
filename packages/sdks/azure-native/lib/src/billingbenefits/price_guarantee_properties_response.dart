// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set only in price guarantee scenario.
class const PriceGuaranteePropertiesResponse({
  /// The date on which prices are to be used for guarantee calculation. Validation: expected to be 00 hours, Format: 2024-09-30T00:00:00Z. Must be in UTC.
  final pulumi.Input<String?>? priceGuaranteeDate,

  /// Supported values: Protected, Locked
  final pulumi.Input<String?>? pricingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'priceGuaranteeDate': ?priceGuaranteeDate,
      'pricingPolicy': ?pricingPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priceGuaranteeDate: pulumi.decodeOptionalInput(
        map['priceGuaranteeDate'],
        pulumi.decodeString,
      ),
      pricingPolicy: pulumi.decodeOptionalInput(
        map['pricingPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
