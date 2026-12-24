// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeProtocolConfiguration({
  /// Server protocol for the agent runtime. Valid values: `HTTP`, `MCP`, `A2A`, `AGUI`.
  final pulumi.Input<String?>? serverProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serverProtocol': ?serverProtocol};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverProtocol: pulumi.decodeOptionalInput(
        map['serverProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
