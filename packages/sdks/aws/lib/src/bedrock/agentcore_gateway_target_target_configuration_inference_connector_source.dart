// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationInferenceConnectorSource({
  /// Identifier for the connector integration (for example, `bedrock-knowledge-bases`).
  required final pulumi.Input<String> connectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectorId': connectorId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
    );
  }
}
