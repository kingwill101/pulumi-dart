// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateManagedProvisioningIssue({
  /// Human readable explanation about the issue. Provided to help address
  /// the configuration issues.
  /// Not guaranteed to be stable. For programmatic access use 'reason' field.
  final pulumi.Input<String?>? details,

  /// Reason for provisioning failures.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'details': ?details, 'reason': ?reason};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
