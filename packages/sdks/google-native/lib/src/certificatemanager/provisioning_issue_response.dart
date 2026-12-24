// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about issues with provisioning a Managed Certificate.
class const ProvisioningIssueResponse({
  /// Human readable explanation about the issue. Provided to help address the configuration issues. Not guaranteed to be stable. For programmatic access use Reason enum.
  required final pulumi.Input<String> details,

  /// Reason for provisioning failures.
  required final pulumi.Input<String> reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'details': details, 'reason': reason};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
    );
  }
}
