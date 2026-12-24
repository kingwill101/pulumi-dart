// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkManagerCrossTenantScope({
  /// List of management groups.
  final pulumi.Input<List<String>?>? managementGroups,

  /// List of subscriptions.
  final pulumi.Input<List<String>?>? subscriptions,

  /// Tenant ID.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroups': ?managementGroups,
      'subscriptions': ?subscriptions,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroups: pulumi.decodeOptionalInput(
        map['managementGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
