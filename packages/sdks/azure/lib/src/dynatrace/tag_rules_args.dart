// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_rules_log_rule.dart';
import 'tag_rules_metric_rule.dart';

/// {@template pulumi_dynatrace_tag_rules_tag_rules_args_doc}
/// The set of arguments for TagRules.
/// {@endtemplate}
/// {@macro pulumi_dynatrace_tag_rules_tag_rules_args_doc}
class const TagRulesArgs({
  /// Set of rules for sending logs for the Monitor resource. A `logRule` block as defined below.
  final pulumi.Input<TagRulesLogRule?>? logRule,

  /// Set of rules for sending metrics for the Monitor resource. A `metricRule` block as defined below.
  final pulumi.Input<TagRulesMetricRule?>? metricRule,

  /// Name of the Dynatrace monitor. Changing this forces a new resource to be created.
  required final pulumi.Input<String> monitorId,

  /// Name of the Dynatrace tag rules. Currently, the only supported value is `default`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logRule':
          ?pulumi.Input.mapOptionalInputValue<
            TagRulesLogRule,
            Map<String, dynamic>
          >(logRule, (value) => value.toMap()),
      'metricRule':
          ?pulumi.Input.mapOptionalInputValue<
            TagRulesMetricRule,
            Map<String, dynamic>
          >(metricRule, (value) => value.toMap()),
      'monitorId': monitorId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logRule: pulumi.decodeOptionalObjectInput(
        map['logRule'],
        TagRulesLogRule.fromMap,
      ),
      metricRule: pulumi.decodeOptionalObjectInput(
        map['metricRule'],
        TagRulesMetricRule.fromMap,
      ),
      monitorId: pulumi.decodeInput(map['monitorId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
