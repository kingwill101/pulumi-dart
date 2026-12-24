// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingPreferenceSetFindingMonthlyCostNetworkEgress({
  /// (Output)
  /// The three-letter currency code defined in ISO 4217.
  final pulumi.Input<String?>? currencyCode,

  /// (Output)
  /// Number of nano (10^-9) units of the amount.
  /// The value must be between -999,999,999 and +999,999,999 inclusive.
  /// If `units` is positive, `nanos` must be positive or zero.
  /// If `units` is zero, `nanos` can be positive, zero, or negative.
  /// If `units` is negative, `nanos` must be negative or zero.
  /// For example $-1.75 is represented as `units`=-1 and `nanos`=-750,000,000.
  final pulumi.Input<int?>? nanos,

  /// (Output)
  /// The whole units of the amount.
  /// For example if `currencyCode` is `"USD"`, then 1 unit is one US dollar.
  final pulumi.Input<String?>? units,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currencyCode': ?currencyCode,
      'nanos': ?nanos,
      'units': ?units,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currencyCode: pulumi.decodeOptionalInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      nanos: pulumi.decodeOptionalInput(map['nanos'], pulumi.decodeInt),
      units: pulumi.decodeOptionalInput(map['units'], pulumi.decodeString),
    );
  }
}
