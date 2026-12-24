// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Type modeling the protocol and version used by an agent/exposed by a deployment.
class const AgentProtocolVersion({
  /// The protocol used by the agent/exposed by a deployment.
  final pulumi.Input<dynamic>? protocol,

  /// The version of the protocol.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'protocol': ?protocol, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
