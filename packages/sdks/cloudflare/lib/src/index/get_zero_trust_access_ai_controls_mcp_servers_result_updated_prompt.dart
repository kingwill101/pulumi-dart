// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessAiControlsMcpServersResultUpdatedPrompt({
  /// Custom name exposed for the capability.
  required final pulumi.Input<String> alias,

  /// Custom description exposed for the capability.
  required final pulumi.Input<String> description,

  /// Whether the capability is available through the MCP server.
  required final pulumi.Input<bool> enabled,

  /// Name of the tool or prompt capability to override.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'description': description,
      'enabled': enabled,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
