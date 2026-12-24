// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_available_label.dart';
import 'get_managed_rule_group_consumed_label.dart';
import 'get_managed_rule_group_rule.dart';

/// Result data returned by getManagedRuleGroup.
class const GetManagedRuleGroupResult({
  /// Labels that one or more rules in this rule group add to matching web requests. See `availableLabels` Block below for details.
  final List<GetManagedRuleGroupAvailableLabel>? availableLabels,

  /// WCUs required for this rule group.
  final int? capacity,

  /// Labels that one or more rules in this rule group match against in label match statements. See `consumedLabels` Block below for details.
  final List<GetManagedRuleGroupConsumedLabel>? consumedLabels,

  /// Label namespace prefix for this rule group. All labels added by rules in this rule group have this prefix.
  final String? labelNamespace,

  /// Name of the header.
  final String? name,
  final String? region,

  /// High-level information about the rules. See `rules` Block below for details.
  final List<GetManagedRuleGroupRule>? rules,
  final String? scope,

  /// ARN of the SNS topic that's used to provide notification of changes to the managed rule group.
  final String? snsTopicArn,
  final String? vendorName,
  final String? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableLabels': ?switch (availableLabels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedRuleGroupAvailableLabel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'capacity': ?capacity,
      'consumedLabels': ?switch (consumedLabels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedRuleGroupConsumedLabel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labelNamespace': ?labelNamespace,
      'name': ?name,
      'region': ?region,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedRuleGroupRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
      'snsTopicArn': ?snsTopicArn,
      'vendorName': ?vendorName,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableLabels: pulumi.decodeOptional(
        map['availableLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupAvailableLabel.fromMap,
        ),
      ),
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeInt),
      consumedLabels: pulumi.decodeOptional(
        map['consumedLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupConsumedLabel.fromMap,
        ),
      ),
      labelNamespace: pulumi.decodeOptional(
        map['labelNamespace'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetManagedRuleGroupRule.fromMap),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      snsTopicArn: pulumi.decodeOptional(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
      vendorName: pulumi.decodeOptional(map['vendorName'], pulumi.decodeString),
      versionName: pulumi.decodeOptional(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}
