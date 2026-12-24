// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_ai_controls_mcp_portals_result_server.dart';

class const GetZeroTrustAccessAiControlsMcpPortalsResult({
  /// Deprecated: use `codeMode` for new integrations. `true` maps to any non-off Code Mode policy; `false` maps to `code_mode: off`. If both fields are sent, they must be consistent or the request returns a 400.
  required final pulumi.Input<bool> allowCodeMode,

  /// Code Mode policy for this portal. `off`: Code Mode is unavailable; query parameters are ignored. `optIn`: Code Mode is off by default; clients turn it on with `?codemode=search_and_execute`. `defaultOn`: Code Mode is on by default; clients can opt out with `?codemode=off`. `enforced`: Code Mode is always on; query parameters are ignored. Defaults to `optIn` when omitted on create. If both `codeMode` and `allowCodeMode` are sent, they must be consistent or the request returns a 400.
  /// Available values: "off", "opt*in", "default*on", "enforced".
  required final pulumi.Input<String> codeMode,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> createdBy,

  /// Optional description of the MCP portal.
  required final pulumi.Input<String> description,

  /// Hostname where the MCP portal is available.
  required final pulumi.Input<String> hostname,

  /// Unique identifier for the MCP portal.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modifiedAt,
  required final pulumi.Input<String> modifiedBy,

  /// Display name for the MCP portal.
  required final pulumi.Input<String> name,

  /// Route outbound MCP traffic through Zero Trust Secure Web Gateway.
  required final pulumi.Input<bool> secureWebGateway,
  required final pulumi.Input<
    List<GetZeroTrustAccessAiControlsMcpPortalsResultServer>
  >
  servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCodeMode': allowCodeMode,
      'codeMode': codeMode,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'description': description,
      'hostname': hostname,
      'id': id,
      'modifiedAt': modifiedAt,
      'modifiedBy': modifiedBy,
      'name': name,
      'secureWebGateway': secureWebGateway,
      'servers':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessAiControlsMcpPortalsResultServer>,
            List<Map<String, dynamic>>
          >(
            servers,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessAiControlsMcpPortalsResultServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCodeMode: pulumi.decodeInput(
        map['allowCodeMode'],
        pulumi.decodeBool,
      ),
      codeMode: pulumi.decodeInput(map['codeMode'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeInput(map['modifiedBy'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secureWebGateway: pulumi.decodeInput(
        map['secureWebGateway'],
        pulumi.decodeBool,
      ),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessAiControlsMcpPortalsResultServer.fromMap,
        ),
      ),
    );
  }
}
