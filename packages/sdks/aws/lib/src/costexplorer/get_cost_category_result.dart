// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule.dart';
import 'get_cost_category_split_charge_rule.dart';

/// Result data returned by getCostCategory.
class const GetCostCategoryResult({
  final String? costCategoryArn,

  /// Default value for the cost category.
  final String? defaultValue,

  /// Effective end data of your Cost Category.
  final String? effectiveEnd,

  /// Effective state data of your Cost Category.
  final String? effectiveStart,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Rule schema version in this particular Cost Category.
  final String? ruleVersion,

  /// Configuration block for the `Expression` object used to categorize costs. See below.
  final List<GetCostCategoryRule>? rules,

  /// Configuration block for the split charge rules used to allocate your charges between your Cost Category values. See below.
  final List<GetCostCategorySplitChargeRule>? splitChargeRules,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategoryArn': ?costCategoryArn,
      'defaultValue': ?defaultValue,
      'effectiveEnd': ?effectiveEnd,
      'effectiveStart': ?effectiveStart,
      'id': ?id,
      'name': ?name,
      'ruleVersion': ?ruleVersion,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCostCategoryRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'splitChargeRules': ?switch (splitChargeRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCostCategorySplitChargeRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategoryArn: pulumi.decodeOptional(
        map['costCategoryArn'],
        pulumi.decodeString,
      ),
      defaultValue: pulumi.decodeOptional(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      effectiveEnd: pulumi.decodeOptional(
        map['effectiveEnd'],
        pulumi.decodeString,
      ),
      effectiveStart: pulumi.decodeOptional(
        map['effectiveStart'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ruleVersion: pulumi.decodeOptional(
        map['ruleVersion'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetCostCategoryRule.fromMap),
      ),
      splitChargeRules: pulumi.decodeOptional(
        map['splitChargeRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategorySplitChargeRule.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
