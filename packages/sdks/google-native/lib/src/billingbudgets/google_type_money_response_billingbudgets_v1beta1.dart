// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an amount of money with its currency type.
class const GoogleTypeMoneyResponseBillingbudgetsV1beta1({
  /// The three-letter currency code defined in ISO 4217.
  required final pulumi.Input<String> currencyCode,

  /// Number of nano (10^-9) units of the amount. The value must be between -999,999,999 and +999,999,999 inclusive. If `units` is positive, `nanos` must be positive or zero. If `units` is zero, `nanos` can be positive, zero, or negative. If `units` is negative, `nanos` must be negative or zero. For example $-1.75 is represented as `units`=-1 and `nanos`=-750,000,000.
  required final pulumi.Input<int> nanos,

  /// The whole units of the amount. For example if `currencyCode` is `"USD"`, then 1 unit is one US dollar.
  required final pulumi.Input<String> units,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currencyCode': currencyCode,
      'nanos': nanos,
      'units': units,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currencyCode: pulumi.decodeInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      nanos: pulumi.decodeInput(map['nanos'], pulumi.decodeInt),
      units: pulumi.decodeInput(map['units'], pulumi.decodeString),
    );
  }
}
