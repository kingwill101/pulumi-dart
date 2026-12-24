// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyConfigurationWafConfig({
  /// Conflict-resolution strategy. Valid values: `MERGE_WHERE_APPLICABLE`.
  required final pulumi.Input<String> conflictResolution,

  /// How remediation is handled when a resource already has a customer-created web ACL. Valid values: `RETROFIT`, `OVERRIDE_ASSOCIATION`, `NO_REMEDIATION`.
  required final pulumi.Input<String> existingCustomerWebAclResolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflictResolution': conflictResolution,
      'existingCustomerWebAclResolution': existingCustomerWebAclResolution,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conflictResolution: pulumi.decodeInput(
        map['conflictResolution'],
        pulumi.decodeString,
      ),
      existingCustomerWebAclResolution: pulumi.decodeInput(
        map['existingCustomerWebAclResolution'],
        pulumi.decodeString,
      ),
    );
  }
}
