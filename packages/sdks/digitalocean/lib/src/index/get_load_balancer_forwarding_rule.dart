// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerForwardingRule({
  /// the id of the tls certificate used for ssl termination if enabled
  required final pulumi.Input<String> certificateId,

  /// the name of the tls certificate used for ssl termination if enabled
  required final pulumi.Input<String> certificateName,

  /// the port on which the load balancer instance will listen
  required final pulumi.Input<int> entryPort,

  /// the protocol used for traffic to the load balancer
  required final pulumi.Input<String> entryProtocol,

  /// the port on the backend Droplets to which the load balancer will send traffic
  required final pulumi.Input<int> targetPort,

  /// the protocol used for traffic to the backend droplets
  required final pulumi.Input<String> targetProtocol,

  /// whether ssl encrypted traffic will be passed through to the backend droplets
  required final pulumi.Input<bool> tlsPassthrough,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': certificateId,
      'certificateName': certificateName,
      'entryPort': entryPort,
      'entryProtocol': entryProtocol,
      'targetPort': targetPort,
      'targetProtocol': targetProtocol,
      'tlsPassthrough': tlsPassthrough,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      entryPort: pulumi.decodeInput(map['entryPort'], pulumi.decodeInt),
      entryProtocol: pulumi.decodeInput(
        map['entryProtocol'],
        pulumi.decodeString,
      ),
      targetPort: pulumi.decodeInput(map['targetPort'], pulumi.decodeInt),
      targetProtocol: pulumi.decodeInput(
        map['targetProtocol'],
        pulumi.decodeString,
      ),
      tlsPassthrough: pulumi.decodeInput(
        map['tlsPassthrough'],
        pulumi.decodeBool,
      ),
    );
  }
}
