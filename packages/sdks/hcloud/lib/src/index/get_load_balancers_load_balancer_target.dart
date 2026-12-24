// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancersLoadBalancerTarget({
  required final pulumi.Input<String> labelSelector,
  required final pulumi.Input<int> serverId,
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
