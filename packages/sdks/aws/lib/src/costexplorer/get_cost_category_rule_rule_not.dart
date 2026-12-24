// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_rule_not_and.dart';
import 'get_cost_category_rule_rule_not_cost_category.dart';
import 'get_cost_category_rule_rule_not_dimension.dart';
import 'get_cost_category_rule_rule_not_not.dart';
import 'get_cost_category_rule_rule_not_or.dart';
import 'get_cost_category_rule_rule_not_tag.dart';

class const GetCostCategoryRuleRuleNot({
  /// Return results that match both `Dimension` objects.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotAnd>> ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotCostCategory>>
  costCategories,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotDimension>>
  dimensions,

  /// Return results that do not match the `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotNot>> nots,

  /// Return results that match either `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotOr>> ors,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotCostCategory>,
            List<Map<String, dynamic>>
          >(
            costCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotCostCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nots':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotNot>,
            List<Map<String, dynamic>>
          >(
            nots,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotNot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ors':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeInput(
        map['ands'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotAnd.fromMap,
        ),
      ),
      costCategories: pulumi.decodeInput(
        map['costCategories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotCostCategory.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotDimension.fromMap,
        ),
      ),
      nots: pulumi.decodeInput(
        map['nots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotNot.fromMap,
        ),
      ),
      ors: pulumi.decodeInput(
        map['ors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotOr.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotTag.fromMap,
        ),
      ),
    );
  }
}
