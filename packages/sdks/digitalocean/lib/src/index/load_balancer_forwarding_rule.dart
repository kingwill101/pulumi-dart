// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerForwardingRule({
  /// **Deprecated** The ID of the TLS certificate to be used for SSL termination. Use `certificateName` instead.
  final pulumi.Input<String?>? certificateId,

  /// The unique name of the TLS certificate to be used for SSL termination.
  final pulumi.Input<String?>? certificateName,

  /// An integer representing the port on which the Load Balancer instance will listen.
  required final pulumi.Input<int> entryPort,

  /// The protocol used for traffic to the Load Balancer. The possible values are: `http`, `https`, `http2`, `http3`, `tcp`, or `udp`.
  required final pulumi.Input<String> entryProtocol,

  /// An integer representing the port on the backend Droplets to which the Load Balancer will send traffic.
  required final pulumi.Input<int> targetPort,

  /// The protocol used for traffic from the Load Balancer to the backend Droplets. The possible values are: `http`, `https`, `http2`, `tcp`, or `udp`.
  required final pulumi.Input<String> targetProtocol,

  /// A boolean value indicating whether SSL encrypted traffic will be passed through to the backend Droplets. The default value is `false`.
  final pulumi.Input<bool?>? tlsPassthrough,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'certificateName': ?certificateName,
      'entryPort': entryPort,
      'entryProtocol': entryProtocol,
      'targetPort': targetPort,
      'targetProtocol': targetProtocol,
      'tlsPassthrough': ?tlsPassthrough,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptionalInput(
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
      tlsPassthrough: pulumi.decodeOptionalInput(
        map['tlsPassthrough'],
        pulumi.decodeBool,
      ),
    );
  }
}
