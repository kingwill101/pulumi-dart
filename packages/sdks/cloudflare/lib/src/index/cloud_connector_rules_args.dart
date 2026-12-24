// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_connector_rules_rule.dart';

/// {@template pulumi_index_cloud_connector_rules_cloud_connector_rules_args_doc}
/// The set of arguments for CloudConnectorRules.
/// {@endtemplate}
/// {@macro pulumi_index_cloud_connector_rules_cloud_connector_rules_args_doc}
class const CloudConnectorRulesArgs({
  required final pulumi.Input<List<CloudConnectorRulesRule>> rules,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<CloudConnectorRulesRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  CloudConnectorRulesRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, CloudConnectorRulesRule.fromMap),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
