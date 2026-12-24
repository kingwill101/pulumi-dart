// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a load balancing rule.
class const LoadBalancingRuleResponse({
  /// The port used for internal connections on the endpoint. Acceptable values are between 1 and 65535.
  required final pulumi.Input<int> backendPort,

  /// The port for the external endpoint. Port numbers for each rule must be unique within the Load Balancer. Acceptable values are between 1 and 65534.
  required final pulumi.Input<int> frontendPort,

  /// The load distribution policy for this rule.
  final pulumi.Input<String?>? loadDistribution,

  /// The prob port used by the load balancing rule. Acceptable values are between 1 and 65535.
  final pulumi.Input<int?>? probePort,

  /// the reference to the load balancer probe used by the load balancing rule.
  required final pulumi.Input<String> probeProtocol,

  /// The probe request path. Only supported for HTTP/HTTPS probes.
  final pulumi.Input<String?>? probeRequestPath,

  /// The reference to the transport protocol used by the load balancing rule.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': backendPort,
      'frontendPort': frontendPort,
      'loadDistribution': ?loadDistribution,
      'probePort': ?probePort,
      'probeProtocol': probeProtocol,
      'probeRequestPath': ?probeRequestPath,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeInput(map['backendPort'], pulumi.decodeInt),
      frontendPort: pulumi.decodeInput(map['frontendPort'], pulumi.decodeInt),
      loadDistribution: pulumi.decodeOptionalInput(
        map['loadDistribution'],
        pulumi.decodeString,
      ),
      probePort: pulumi.decodeOptionalInput(map['probePort'], pulumi.decodeInt),
      probeProtocol: pulumi.decodeInput(
        map['probeProtocol'],
        pulumi.decodeString,
      ),
      probeRequestPath: pulumi.decodeOptionalInput(
        map['probeRequestPath'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
