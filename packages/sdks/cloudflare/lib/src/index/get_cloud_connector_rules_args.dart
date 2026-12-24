// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_cloud_connector_rules_get_cloud_connector_rules_args_doc}
/// Arguments for getCloudConnectorRules.
/// {@endtemplate}
/// {@macro pulumi_index_get_cloud_connector_rules_get_cloud_connector_rules_args_doc}
class const GetCloudConnectorRulesArgs({
  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString));
  }
}
