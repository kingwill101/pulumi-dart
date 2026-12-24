// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_ai_controls_mcp_portal_filter.dart';
import 'get_zero_trust_access_ai_controls_mcp_portal_server.dart';

/// Result data returned by getZeroTrustAccessAiControlsMcpPortal.
class const GetZeroTrustAccessAiControlsMcpPortalResult({
  final String? accountId,

  /// Deprecated: use `codeMode` for new integrations. `true` maps to any non-off Code Mode policy; `false` maps to `code_mode: off`. If both fields are sent, they must be consistent or the request returns a 400.
  final bool? allowCodeMode,

  /// Code Mode policy for this portal. `off`: Code Mode is unavailable; query parameters are ignored. `optIn`: Code Mode is off by default; clients turn it on with `?codemode=search_and_execute`. `defaultOn`: Code Mode is on by default; clients can opt out with `?codemode=off`. `enforced`: Code Mode is always on; query parameters are ignored. Defaults to `optIn` when omitted on create. If both `codeMode` and `allowCodeMode` are sent, they must be consistent or the request returns a 400.
  /// Available values: "off", "opt*in", "default*on", "enforced".
  final String? codeMode,
  final String? createdAt,
  final String? createdBy,

  /// Optional description of the MCP portal.
  final String? description,
  final GetZeroTrustAccessAiControlsMcpPortalFilter? filter,

  /// Hostname where the MCP portal is available.
  final String? hostname,

  /// Unique identifier for the MCP portal.
  final String? id,
  final String? modifiedAt,
  final String? modifiedBy,

  /// Display name for the MCP portal.
  final String? name,

  /// Route outbound MCP traffic through Zero Trust Secure Web Gateway.
  final bool? secureWebGateway,
  final List<GetZeroTrustAccessAiControlsMcpPortalServer>? servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowCodeMode': ?allowCodeMode,
      'codeMode': ?codeMode,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'filter': ?filter?.toMap(),
      'hostname': ?hostname,
      'id': ?id,
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'name': ?name,
      'secureWebGateway': ?secureWebGateway,
      'servers': ?switch (servers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessAiControlsMcpPortalServer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowCodeMode: pulumi.decodeOptional(
        map['allowCodeMode'],
        pulumi.decodeBool,
      ),
      codeMode: pulumi.decodeOptional(map['codeMode'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustAccessAiControlsMcpPortalFilter.fromMap,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeOptional(map['modifiedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secureWebGateway: pulumi.decodeOptional(
        map['secureWebGateway'],
        pulumi.decodeBool,
      ),
      servers: pulumi.decodeOptional(
        map['servers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessAiControlsMcpPortalServer.fromMap,
        ),
      ),
    );
  }
}
