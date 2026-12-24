// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessAiControlsMcpPortalsResultServerUpdatedPrompt({
  /// Effective availability of the capability: the portal-level value when set, otherwise the server-level value.
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> portalAlias,
  required final pulumi.Input<String> portalDescription,

  /// Availability set on this portal. Absent when the portal does not set it.
  required final pulumi.Input<bool> portalEnabled,
  required final pulumi.Input<String> serverAlias,
  required final pulumi.Input<String> serverDescription,

  /// Availability set on the MCP server. Absent when the server does not set it.
  required final pulumi.Input<bool> serverEnabled,
}) {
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      portalAlias: pulumi.decodeInput(map['portalAlias'], pulumi.decodeString),
      portalDescription: pulumi.decodeInput(
        map['portalDescription'],
        pulumi.decodeString,
      ),
      portalEnabled: pulumi.decodeInput(
        map['portalEnabled'],
        pulumi.decodeBool,
      ),
      serverAlias: pulumi.decodeInput(map['serverAlias'], pulumi.decodeString),
      serverDescription: pulumi.decodeInput(
        map['serverDescription'],
        pulumi.decodeString,
      ),
      serverEnabled: pulumi.decodeInput(
        map['serverEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
