// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt {
  /// Effective availability of the capability: the portal-level value when set, otherwise the server-level value.
  final pulumi.Input<bool> enabled;
  final pulumi.Input<String> name;
  final pulumi.Input<String> portalAlias;
  final pulumi.Input<String> portalDescription;
  /// Availability set on this portal. Absent when the portal does not set it.
  final pulumi.Input<bool> portalEnabled;
  final pulumi.Input<String> serverAlias;
  final pulumi.Input<String> serverDescription;
  /// Availability set on the MCP server. Absent when the server does not set it.
  final pulumi.Input<bool> serverEnabled;

  /// Creates a new [GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt].
  /// [enabled] Effective availability of the capability: the portal-level value when set, otherwise the server-level value.
  /// [name] Required.
  /// [portalAlias] Required.
  /// [portalDescription] Required.
  /// [portalEnabled] Availability set on this portal. Absent when the portal does not set it.
  /// [serverAlias] Required.
  /// [serverDescription] Required.
  /// [serverEnabled] Availability set on the MCP server. Absent when the server does not set it.
  const GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt({
    required this.enabled,
    required this.name,
    required this.portalAlias,
    required this.portalDescription,
    required this.portalEnabled,
    required this.serverAlias,
    required this.serverDescription,
    required this.serverEnabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'name': name,
      'portalAlias': portalAlias,
      'portalDescription': portalDescription,
      'portalEnabled': portalEnabled,
      'serverAlias': serverAlias,
      'serverDescription': serverDescription,
      'serverEnabled': serverEnabled,
    };
  }

  factory GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt.fromMap(Map<String, dynamic> map) {
    return GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt(
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      name: pulumi.Input.fromValue(map['name'] as String),
      portalAlias: pulumi.Input.fromValue(map['portalAlias'] as String),
      portalDescription: pulumi.Input.fromValue(map['portalDescription'] as String),
      portalEnabled: pulumi.Input.fromValue(map['portalEnabled'] as bool),
      serverAlias: pulumi.Input.fromValue(map['serverAlias'] as String),
      serverDescription: pulumi.Input.fromValue(map['serverDescription'] as String),
      serverEnabled: pulumi.Input.fromValue(map['serverEnabled'] as bool),
    );
  }
}
