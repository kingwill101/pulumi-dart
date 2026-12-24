// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkManagerCrossTenantScope({
  /// A list of management groups used as cross tenant scope for the Network Manager.
  required final pulumi.Input<List<String>> managementGroups,

  /// A list of subscriptions used as cross tenant scope for the Network Manager.
  required final pulumi.Input<List<String>> subscriptions,

  /// The tenant ID of the cross tenant scope.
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
