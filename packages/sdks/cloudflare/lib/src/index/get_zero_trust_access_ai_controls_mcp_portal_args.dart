// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_ai_controls_mcp_portal_filter.dart';

/// {@template pulumi_index_get_zero_trust_access_ai_controls_mcp_portal_get_zero_trust_access_ai_controls_mcp_portal_args_doc}
/// Arguments for getZeroTrustAccessAiControlsMcpPortal.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_ai_controls_mcp_portal_get_zero_trust_access_ai_controls_mcp_portal_args_doc}
class const GetZeroTrustAccessAiControlsMcpPortalArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustAccessAiControlsMcpPortalFilter?>? filter,

  /// Unique identifier for the MCP portal.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustAccessAiControlsMcpPortalFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustAccessAiControlsMcpPortalFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
