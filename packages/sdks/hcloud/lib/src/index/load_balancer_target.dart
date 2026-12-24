// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerTarget({
  final pulumi.Input<int?>? serverId,

  /// (string) Type of the Load Balancer Algorithm. `roundRobin` or `leastConnections`
  required final pulumi.Input<String> type,
  final pulumi.Input<bool?>? usePrivateIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverId': ?serverId,
      'type': type,
      'usePrivateIp': ?usePrivateIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usePrivateIp: pulumi.decodeOptionalInput(
        map['usePrivateIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
