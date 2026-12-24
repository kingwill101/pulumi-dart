// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway load balancer tunnel interface of a load balancer backend address pool.
class const GatewayLoadBalancerTunnelInterfaceResponse({
  /// Identifier of gateway load balancer tunnel interface.
  final pulumi.Input<int?>? identifier,

  /// Port of gateway load balancer tunnel interface.
  final pulumi.Input<int?>? port,

  /// Protocol of gateway load balancer tunnel interface.
  final pulumi.Input<String?>? protocol,

  /// Traffic type of gateway load balancer tunnel interface.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': ?identifier,
      'port': ?port,
      'protocol': ?protocol,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
