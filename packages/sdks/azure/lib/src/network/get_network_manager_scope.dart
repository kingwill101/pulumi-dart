// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkManagerScope({
  /// A list of management group IDs used a scope for the Network Manager.
  required final pulumi.Input<List<String>> managementGroupIds,

  /// A list of subscription IDs used as the scope for the Network Manager.
  required final pulumi.Input<List<String>> subscriptionIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupIds': managementGroupIds,
      'subscriptionIds': subscriptionIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupIds: pulumi.decodeInput(
        map['managementGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriptionIds: pulumi.decodeInput(
        map['subscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
