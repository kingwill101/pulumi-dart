// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_ai_controls_mcp_portals_get_zero_trust_access_ai_controls_mcp_portals_args_doc}
/// Arguments for getZeroTrustAccessAiControlsMcpPortals.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_ai_controls_mcp_portals_get_zero_trust_access_ai_controls_mcp_portals_args_doc}
class const GetZeroTrustAccessAiControlsMcpPortalsArgs({
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Search by id, name, hostname
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
