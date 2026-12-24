// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Type modeling the protocol and version used by an agent/exposed by a deployment.
class const AgentProtocolVersionResponse({
  /// The protocol used by the agent/exposed by a deployment.
  final pulumi.Input<String?>? protocol,

  /// The version of the protocol.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'protocol': ?protocol, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
