// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_ai_controls_mcp_portal_server.dart';

/// {@template pulumi_index_zero_trust_access_ai_controls_mcp_portal_zero_trust_access_ai_controls_mcp_portal_args_doc}
/// The set of arguments for ZeroTrustAccessAiControlsMcpPortal.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_ai_controls_mcp_portal_zero_trust_access_ai_controls_mcp_portal_args_doc}
class const ZeroTrustAccessAiControlsMcpPortalArgs({
  required final pulumi.Input<String> accountId,

  /// Deprecated: use `codeMode` for new integrations. `true` maps to any non-off Code Mode policy; `false` maps to `code_mode: off`. If both fields are sent, they must be consistent or the request returns a 400.
  final pulumi.Input<bool?>? allowCodeMode,

  /// Code Mode policy for this portal. `off`: Code Mode is unavailable; query parameters are ignored. `optIn`: Code Mode is off by default; clients turn it on with `?codemode=search_and_execute`. `defaultOn`: Code Mode is on by default; clients can opt out with `?codemode=off`. `enforced`: Code Mode is always on; query parameters are ignored. Defaults to `optIn` when omitted on create. If both `codeMode` and `allowCodeMode` are sent, they must be consistent or the request returns a 400.
  /// Available values: "off", "opt*in", "default*on", "enforced".
  final pulumi.Input<String?>? codeMode,

  /// Optional description of the MCP portal.
  final pulumi.Input<String?>? description,

  /// Hostname where the MCP portal is available.
  required final pulumi.Input<String> hostname,

  /// Display name for the MCP portal.
  required final pulumi.Input<String> name,

  /// Route outbound MCP traffic through Zero Trust Secure Web Gateway.
  final pulumi.Input<bool?>? secureWebGateway,

  /// MCP servers attached to the portal and their portal-specific settings.
  final pulumi.Input<List<ZeroTrustAccessAiControlsMcpPortalServer>?>? servers,

  /// Unique identifier for the MCP portal.
  required final pulumi.Input<String> zeroTrustAccessAiControlsMcpPortalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'allowCodeMode': ?allowCodeMode,
      'codeMode': ?codeMode,
      'description': ?description,
      'hostname': hostname,
      'name': name,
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
          zeroTrustAccessAiControlsMcpPortalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      allowCodeMode: pulumi.decodeOptionalInput(
        map['allowCodeMode'],
        pulumi.decodeBool,
      ),
      codeMode: pulumi.decodeOptionalInput(
        map['codeMode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
      zeroTrustAccessAiControlsMcpPortalId: pulumi.decodeInput(
        map['zeroTrustAccessAiControlsMcpPortalId'],
        pulumi.decodeString,
      ),
    );
  }
}
