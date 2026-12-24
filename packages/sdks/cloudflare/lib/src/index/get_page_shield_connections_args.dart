// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_page_shield_connections_get_page_shield_connections_args_doc}
/// Arguments for getPageShieldConnections.
/// {@endtemplate}
/// {@macro pulumi_index_get_page_shield_connections_get_page_shield_connections_args_doc}
class const GetPageShieldConnectionsArgs({
  /// Identifier
  required final pulumi.Input<String> connectionId,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectionId': connectionId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
