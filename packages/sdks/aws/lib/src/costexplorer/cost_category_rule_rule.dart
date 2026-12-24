// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_category_rule_rule_and.dart';
import 'cost_category_rule_rule_cost_category.dart';
import 'cost_category_rule_rule_dimension.dart';
import 'cost_category_rule_rule_not.dart';
import 'cost_category_rule_rule_or.dart';
import 'cost_category_rule_rule_tags.dart';

class const CostCategoryRuleRule({
  /// Return results that match both `Dimension` objects.
  final pulumi.Input<List<CostCategoryRuleRuleAnd>?>? ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  final pulumi.Input<CostCategoryRuleRuleCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  final pulumi.Input<CostCategoryRuleRuleDimension?>? dimension,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<CostCategoryRuleRuleNot?>? not,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<List<CostCategoryRuleRuleOr>?>? ors,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  final pulumi.Input<CostCategoryRuleRuleTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<CostCategoryRuleRuleAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  CostCategoryRuleRuleAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<CostCategoryRuleRuleOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  CostCategoryRuleRuleOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) =>
            pulumi.decodeObjectList(value, CostCategoryRuleRuleAnd.fromMap),
      ),
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        CostCategoryRuleRuleCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        CostCategoryRuleRuleDimension.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        CostCategoryRuleRuleNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, CostCategoryRuleRuleOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        CostCategoryRuleRuleTags.fromMap,
      ),
    );
  }
}
