// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LoadBalancerTarget resources.
class const LoadBalancerTargetState({
  /// IP address for an IP Target. Required if
  /// `type` is `ip`.
  final pulumi.Input<String?>? ip,

  /// Label Selector selecting targets
  /// for this Load Balancer. Required if `type` is `labelSelector`.
  final pulumi.Input<String?>? labelSelector,

  /// ID of the Load Balancer to which
  /// the target gets attached.
  final pulumi.Input<int?>? loadBalancerId,

  /// ID of the server which should be a
  /// target for this Load Balancer. Required if `type` is `server`
  final pulumi.Input<int?>? serverId,

  /// Type of the target. Possible values
  /// `server`, `labelSelector`, `ip`.
  final pulumi.Input<String?>? type,

  /// use the private IP to connect to
  /// Load Balancer targets. Only allowed if type is `server` or
  /// `labelSelector`.
  final pulumi.Input<bool?>? usePrivateIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ip': ?ip,
      'labelSelector': ?labelSelector,
      'loadBalancerId': ?loadBalancerId,
      'serverId': ?serverId,
      'type': ?type,
      'usePrivateIp': ?usePrivateIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      labelSelector: pulumi.decodeOptionalInput(
        map['labelSelector'],
        pulumi.decodeString,
      ),
      loadBalancerId: pulumi.decodeOptionalInput(
        map['loadBalancerId'],
        pulumi.decodeInt,
      ),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      usePrivateIp: pulumi.decodeOptionalInput(
        map['usePrivateIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
