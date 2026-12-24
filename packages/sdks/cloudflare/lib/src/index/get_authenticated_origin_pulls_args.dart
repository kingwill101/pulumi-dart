// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_authenticated_origin_pulls_get_authenticated_origin_pulls_args_doc}
/// Arguments for getAuthenticatedOriginPulls.
/// {@endtemplate}
/// {@macro pulumi_index_get_authenticated_origin_pulls_get_authenticated_origin_pulls_args_doc}
class const GetAuthenticatedOriginPullsArgs({
  /// The hostname on the origin for which the client certificate uploaded will be used.
  required final pulumi.Input<String> hostname,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostname': hostname, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
