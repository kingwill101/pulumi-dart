// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_connector_rules_rule_parameters.dart';

class const CloudConnectorRulesRule({
  /// Cloud Provider type
  /// Available values: "aws*s3", "cloudflare*r2", "gcp*storage", "azure*storage", "ociStorage".
  final pulumi.Input<String?>? cloudConnectorRulesProvider,
  final pulumi.Input<String?>? description,
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<String?>? expression,
  final pulumi.Input<String?>? id,

  /// Parameters of Cloud Connector Rule
  final pulumi.Input<CloudConnectorRulesRuleParameters?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudConnectorRulesProvider': ?cloudConnectorRulesProvider,
      'description': ?description,
      'enabled': ?enabled,
      'expression': ?expression,
      'id': ?id,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            CloudConnectorRulesRuleParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudConnectorRulesProvider: pulumi.decodeOptionalInput(
        map['cloudConnectorRulesProvider'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        CloudConnectorRulesRuleParameters.fromMap,
      ),
    );
  }
}
