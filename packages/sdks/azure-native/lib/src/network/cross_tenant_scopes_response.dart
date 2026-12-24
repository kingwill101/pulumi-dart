// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cross tenant scopes.
class const CrossTenantScopesResponse({
  /// List of management groups.
  required final pulumi.Input<List<String>> managementGroups,

  /// List of subscriptions.
  required final pulumi.Input<List<String>> subscriptions,

  /// Tenant ID.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroups': managementGroups,
      'subscriptions': subscriptions,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroups: pulumi.decodeInput(
        map['managementGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriptions: pulumi.decodeInput(
        map['subscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
