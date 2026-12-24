// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_prometheus_rule_group_rule.dart';

/// {@template pulumi_monitoring_alert_prometheus_rule_group_alert_prometheus_rule_group_args_doc}
/// The set of arguments for AlertPrometheusRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_monitoring_alert_prometheus_rule_group_alert_prometheus_rule_group_args_doc}
class const AlertPrometheusRuleGroupArgs({
  /// Specifies the name of the Managed Kubernetes Cluster.
  final pulumi.Input<String?>? clusterName,

  /// The description of the Alert Management Prometheus Rule Group.
  final pulumi.Input<String?>? description,

  /// Specifies the interval in which to run the Alert Management Prometheus Rule Group represented in ISO 8601 duration format. Possible values are between `PT1M` and `PT15M`.
  final pulumi.Input<String?>? interval,

  /// Specifies the Azure Region where the Alert Management Prometheus Rule Group should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Alert Management Prometheus Rule Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the Alert Management Prometheus Rule Group should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Is this Alert Management Prometheus Rule Group enabled? Possible values are `true` and `false`.
  final pulumi.Input<bool?>? ruleGroupEnabled,

  /// One or more `rule` blocks as defined below.
  required final pulumi.Input<List<AlertPrometheusRuleGroupRule>> rules,

  /// Specifies the resource ID of the Azure Monitor Workspace.
  required final pulumi.Input<List<String>> scopes,

  /// A mapping of tags to assign to the Alert Management Prometheus Rule Group.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'description': ?description,
      'interval': ?interval,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'ruleGroupEnabled': ?ruleGroupEnabled,
      'rules':
          pulumi.Input.mapInputValue<
            List<AlertPrometheusRuleGroupRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AlertPrometheusRuleGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleGroupEnabled: pulumi.decodeOptionalInput(
        map['ruleGroupEnabled'],
        pulumi.decodeBool,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertPrometheusRuleGroupRule.fromMap,
        ),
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
