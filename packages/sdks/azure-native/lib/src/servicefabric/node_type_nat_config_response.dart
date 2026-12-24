// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides information about NAT configuration on the default public Load Balancer for the node type.
class const NodeTypeNatConfigResponse({
  /// The internal port for the NAT configuration.
  final pulumi.Input<int?>? backendPort,

  /// The port range end for the external endpoint.
  final pulumi.Input<int?>? frontendPortRangeEnd,

  /// The port range start for the external endpoint.
  final pulumi.Input<int?>? frontendPortRangeStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': ?backendPort,
      'frontendPortRangeEnd': ?frontendPortRangeEnd,
      'frontendPortRangeStart': ?frontendPortRangeStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
      ),
      frontendPortRangeEnd: pulumi.decodeOptionalInput(
        map['frontendPortRangeEnd'],
        pulumi.decodeInt,
      ),
      frontendPortRangeStart: pulumi.decodeOptionalInput(
        map['frontendPortRangeStart'],
        pulumi.decodeInt,
      ),
    );
  }
}
