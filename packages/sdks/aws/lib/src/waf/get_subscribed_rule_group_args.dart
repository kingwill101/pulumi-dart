// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_waf_get_subscribed_rule_group_get_subscribed_rule_group_args_doc}
/// Arguments for getSubscribedRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_waf_get_subscribed_rule_group_get_subscribed_rule_group_args_doc}
class const GetSubscribedRuleGroupArgs({
  /// Name of the WAF rule group.
  final pulumi.Input<String?>? metricName,

  /// Name of the WAF rule group.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metricName': ?metricName, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
