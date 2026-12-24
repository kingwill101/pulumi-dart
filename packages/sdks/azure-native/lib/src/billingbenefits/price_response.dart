// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PriceResponse({
  final pulumi.Input<double?>? amount,

  /// The ISO 4217 3-letter currency code for the currency used by this purchase record.
  final pulumi.Input<String?>? currencyCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'amount': ?amount, 'currencyCode': ?currencyCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeNumber),
      currencyCode: pulumi.decodeOptionalInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
    );
  }
}
