// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Commitment towards the benefit.
class const CommitmentResponse({
  final pulumi.Input<double?>? amount,

  /// The ISO 4217 3-letter currency code for the currency used by this purchase record.
  final pulumi.Input<String?>? currencyCode,

  /// The grain of the commitment.
  final pulumi.Input<String?>? grain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'currencyCode': ?currencyCode,
      'grain': ?grain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeNumber),
      currencyCode: pulumi.decodeOptionalInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      grain: pulumi.decodeOptionalInput(map['grain'], pulumi.decodeString),
    );
  }
}
