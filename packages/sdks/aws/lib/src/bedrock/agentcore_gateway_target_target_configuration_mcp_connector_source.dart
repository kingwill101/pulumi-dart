// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationMcpConnectorSource({
  /// Identifier for the connector integration (for example, `bedrock-knowledge-bases`).
  required final pulumi.Input<String> connectorId,

  /// Version of the connector to use (for example, `1.2.0`).
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectorId': connectorId, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
