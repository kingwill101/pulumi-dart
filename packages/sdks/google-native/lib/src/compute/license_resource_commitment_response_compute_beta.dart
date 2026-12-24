// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Commitment for a particular license resource.
class const LicenseResourceCommitmentResponseComputeBeta({
  /// The number of licenses purchased.
  required final pulumi.Input<String> amount,

  /// Specifies the core range of the instance for which this license applies.
  required final pulumi.Input<String> coresPerLicense,

  /// Any applicable license URI.
  required final pulumi.Input<String> license,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': amount,
      'coresPerLicense': coresPerLicense,
      'license': license,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeInput(map['amount'], pulumi.decodeString),
      coresPerLicense: pulumi.decodeInput(
        map['coresPerLicense'],
        pulumi.decodeString,
      ),
      license: pulumi.decodeInput(map['license'], pulumi.decodeString),
    );
  }
}
