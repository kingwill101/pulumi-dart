// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_ai_controls_mcp_portal_server.dart';

/// Input properties used for looking up and filtering ZeroTrustAccessAiControlsMcpPortal resources.
class const ZeroTrustAccessAiControlsMcpPortalState({
  final pulumi.Input<String?>? accountId,

  /// Deprecated: use `codeMode` for new integrations. `true` maps to any non-off Code Mode policy; `false` maps to `code_mode: off`. If both fields are sent, they must be consistent or the request returns a 400.
  final pulumi.Input<bool?>? allowCodeMode,

  /// Code Mode policy for this portal. `off`: Code Mode is unavailable; query parameters are ignored. `optIn`: Code Mode is off by default; clients turn it on with `?codemode=search_and_execute`. `defaultOn`: Code Mode is on by default; clients can opt out with `?codemode=off`. `enforced`: Code Mode is always on; query parameters are ignored. Defaults to `optIn` when omitted on create. If both `codeMode` and `allowCodeMode` are sent, they must be consistent or the request returns a 400.
  /// Available values: "off", "opt*in", "default*on", "enforced".
  final pulumi.Input<String?>? codeMode,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? createdBy,

  /// Optional description of the MCP portal.
  final pulumi.Input<String?>? description,

  /// Hostname where the MCP portal is available.
  final pulumi.Input<String?>? hostname,
  final pulumi.Input<String?>? modifiedAt,
  final pulumi.Input<String?>? modifiedBy,

  /// Display name for the MCP portal.
  final pulumi.Input<String?>? name,

  /// Route outbound MCP traffic through Zero Trust Secure Web Gateway.
  final pulumi.Input<bool?>? secureWebGateway,

  /// MCP servers attached to the portal and their portal-specific settings.
  final pulumi.Input<List<ZeroTrustAccessAiControlsMcpPortalServer>?>? servers,

  /// Unique identifier for the MCP portal.
  final pulumi.Input<String?>? zeroTrustAccessAiControlsMcpPortalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowCodeMode': ?allowCodeMode,
      'codeMode': ?codeMode,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'hostname': ?hostname,
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'name': ?name,
      'secureWebGateway': ?secureWebGateway,
      'servers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessAiControlsMcpPortalServer>,
            List<Map<String, dynamic>>
          >(
            servers,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessAiControlsMcpPortalServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zeroTrustAccessAiControlsMcpPortalId':
          ?zeroTrustAccessAiControlsMcpPortalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allowCodeMode: pulumi.decodeOptionalInput(
        map['allowCodeMode'],
        pulumi.decodeBool,
      ),
      codeMode: pulumi.decodeOptionalInput(
        map['codeMode'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      modifiedBy: pulumi.decodeOptionalInput(
        map['modifiedBy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secureWebGateway: pulumi.decodeOptionalInput(
        map['secureWebGateway'],
        pulumi.decodeBool,
      ),
      servers: pulumi.decodeOptionalInput(
        map['servers'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessAiControlsMcpPortalServer.fromMap,
        ),
      ),
      zeroTrustAccessAiControlsMcpPortalId: pulumi.decodeOptionalInput(
        map['zeroTrustAccessAiControlsMcpPortalId'],
        pulumi.decodeString,
      ),
    );
  }
}
