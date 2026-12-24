// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGatewayMcpServerDiscoveredTool({
  /// The description shown on the server's catalog card, at most 1024 characters.
  final pulumi.Input<String?>? description,

  /// Whether the tool is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The tool's name on the server.
  final pulumi.Input<String?>? name,

  /// Why the tool is quarantined.
  final pulumi.Input<String?>? quarantineReason,

  /// Whether the tool is quarantined.
  final pulumi.Input<bool?>? quarantined,

  /// The tool's catalog slug, used in `enabledTools`.
  final pulumi.Input<String?>? toolSlug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enabled': ?enabled,
      'name': ?name,
      'quarantineReason': ?quarantineReason,
      'quarantined': ?quarantined,
      'toolSlug': ?toolSlug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      quarantineReason: pulumi.decodeOptionalInput(
        map['quarantineReason'],
        pulumi.decodeString,
      ),
      quarantined: pulumi.decodeOptionalInput(
        map['quarantined'],
        pulumi.decodeBool,
      ),
      toolSlug: pulumi.decodeOptionalInput(
        map['toolSlug'],
        pulumi.decodeString,
      ),
    );
  }
}
