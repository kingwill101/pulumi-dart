// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationMcpConnectorConfigurationParameterOverride({
  /// Agent-facing description override for this parameter.
  final pulumi.Input<String?>? description,

  /// JSON Pointer path identifying the parameter (for example, `/numberOfResults` or `/filter`).
  required final pulumi.Input<String> path,

  /// Whether to make this parameter visible to the agent. If not specified, uses the service default.
  final pulumi.Input<bool?>? visible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'path': path,
      'visible': ?visible,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      visible: pulumi.decodeOptionalInput(map['visible'], pulumi.decodeBool),
    );
  }
}
