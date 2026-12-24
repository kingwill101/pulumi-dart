// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cognitive Services account commitment quota.
class const CommitmentQuotaResponse({
  /// Commitment quota quantity.
  final pulumi.Input<double?>? quantity,

  /// Commitment quota unit.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'quantity': ?quantity, 'unit': ?unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quantity: pulumi.decodeOptionalInput(
        map['quantity'],
        pulumi.decodeNumber,
      ),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
