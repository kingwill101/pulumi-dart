// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Commitment for a particular license resource.
class const LicenseResourceCommitmentComputeBeta({
  /// The number of licenses purchased.
  final pulumi.Input<String?>? amount,

  /// Specifies the core range of the instance for which this license applies.
  final pulumi.Input<String?>? coresPerLicense,

  /// Any applicable license URI.
  final pulumi.Input<String?>? license,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'coresPerLicense': ?coresPerLicense,
      'license': ?license,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeString),
      coresPerLicense: pulumi.decodeOptionalInput(
        map['coresPerLicense'],
        pulumi.decodeString,
      ),
      license: pulumi.decodeOptionalInput(map['license'], pulumi.decodeString),
    );
  }
}
