// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_connector_rules_rule.dart';

/// Input properties used for looking up and filtering CloudConnectorRules resources.
class const CloudConnectorRulesState({
  final pulumi.Input<List<CloudConnectorRulesRule>?>? rules,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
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
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, CloudConnectorRulesRule.fromMap),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
