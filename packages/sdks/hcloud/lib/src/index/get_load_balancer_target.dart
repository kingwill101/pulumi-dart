// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerTarget({
  /// (string) Label Selector to add a group of resources based on the label.
  required final pulumi.Input<String> labelSelector,

  /// (int) ID of the server which should be a target for this Load Balancer.
  required final pulumi.Input<int> serverId,

  /// (string) Type of the target. `server` or `labelSelector`
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelSelector': labelSelector,
      'serverId': serverId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSelector: pulumi.decodeInput(
        map['labelSelector'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
