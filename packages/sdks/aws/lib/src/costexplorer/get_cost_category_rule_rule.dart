// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_rule_and.dart';
import 'get_cost_category_rule_rule_cost_category.dart';
import 'get_cost_category_rule_rule_dimension.dart';
import 'get_cost_category_rule_rule_not.dart';
import 'get_cost_category_rule_rule_or.dart';
import 'get_cost_category_rule_rule_tag.dart';

class const GetCostCategoryRuleRule({
  /// Return results that match both `Dimension` objects.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAnd>> ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleCostCategory>>
  costCategories,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleDimension>>
  dimensions,

  /// Return results that do not match the `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNot>> nots,

  /// Return results that match either `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleOr>> ors,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleCostCategory>,
            List<Map<String, dynamic>>
          >(
            costCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleCostCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nots':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNot>,
            List<Map<String, dynamic>>
          >(
            nots,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ors':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeInput(
        map['ands'],
        (value) =>
            pulumi.decodeObjectList(value, GetCostCategoryRuleRuleAnd.fromMap),
      ),
      costCategories: pulumi.decodeInput(
        map['costCategories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleCostCategory.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleDimension.fromMap,
        ),
      ),
      nots: pulumi.decodeInput(
        map['nots'],
        (value) =>
            pulumi.decodeObjectList(value, GetCostCategoryRuleRuleNot.fromMap),
      ),
      ors: pulumi.decodeInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, GetCostCategoryRuleRuleOr.fromMap),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) =>
            pulumi.decodeObjectList(value, GetCostCategoryRuleRuleTag.fromMap),
      ),
    );
  }
}
