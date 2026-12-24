// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedClusterLbRule({
  /// LB Backend port.
  required final pulumi.Input<int> backendPort,

  /// LB Frontend port.
  required final pulumi.Input<int> frontendPort,

  /// Protocol for the probe. Can be one of `tcp`, `udp`, `http`, or `https`.
  required final pulumi.Input<String> probeProtocol,

  /// Path for the probe to check, when probe protocol is set to `http`.
  final pulumi.Input<String?>? probeRequestPath,

  /// The transport protocol used in this rule. Can be one of `tcp` or `udp`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': backendPort,
      'frontendPort': frontendPort,
      'probeProtocol': probeProtocol,
      'probeRequestPath': ?probeRequestPath,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeInput(map['backendPort'], pulumi.decodeInt),
      frontendPort: pulumi.decodeInput(map['frontendPort'], pulumi.decodeInt),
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
