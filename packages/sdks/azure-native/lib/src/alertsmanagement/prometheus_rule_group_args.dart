// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prometheus_rule.dart';

/// {@template pulumi_alertsmanagement_prometheus_rule_group_args_doc}
/// The set of arguments for PrometheusRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_prometheus_rule_group_args_doc}
class const PrometheusRuleGroupArgs({
  /// Apply rule to data from a specific cluster.
  final pulumi.Input<String?>? clusterName,

  /// Rule group description.
  final pulumi.Input<String?>? description,

  /// Enable/disable rule group.
  final pulumi.Input<bool?>? enabled,

  /// The interval in which to run the Prometheus rule group represented in ISO 8601 duration format. Should be between 1 and 15 minutes
  final pulumi.Input<String?>? interval,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the rule group.
  final pulumi.Input<String?>? ruleGroupName,

  /// Defines the rules in the Prometheus rule group.
  required final pulumi.Input<List<PrometheusRule>> rules,

  /// Target Azure Monitor workspaces resource ids. This api-version is currently limited to creating with one scope. This may change in future.
  required final pulumi.Input<List<String>> scopes,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'description': ?description,
      'enabled': ?enabled,
      'interval': ?interval,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'ruleGroupName': ?ruleGroupName,
      'rules':
          pulumi.Input.mapInputValue<
            List<PrometheusRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<PrometheusRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'scopes': scopes,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleGroupName: pulumi.decodeOptionalInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, PrometheusRule.fromMap),
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
