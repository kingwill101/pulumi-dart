// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2CustomDomainStatus({
  /// Ownership status of the domain.
  /// Available values: "pending", "active", "deactivated", "blocked", "error", "unknown".
  required final pulumi.Input<String> ownership,

  /// SSL certificate status.
  /// Available values: "initializing", "pending", "active", "deactivated", "error", "unknown".
  required final pulumi.Input<String> ssl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ownership': ownership, 'ssl': ssl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ownership: pulumi.decodeInput(map['ownership'], pulumi.decodeString),
      ssl: pulumi.decodeInput(map['ssl'], pulumi.decodeString),
    );
  }
}
