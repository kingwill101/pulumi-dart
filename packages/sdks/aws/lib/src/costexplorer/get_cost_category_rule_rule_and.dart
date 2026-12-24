// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_rule_and_and.dart';
import 'get_cost_category_rule_rule_and_cost_category.dart';
import 'get_cost_category_rule_rule_and_dimension.dart';
import 'get_cost_category_rule_rule_and_not.dart';
import 'get_cost_category_rule_rule_and_or.dart';
import 'get_cost_category_rule_rule_and_tag.dart';

class const GetCostCategoryRuleRuleAnd({
  /// Return results that match both `Dimension` objects.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndAnd>> ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndCostCategory>>
  costCategories,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndDimension>>
  dimensions,

  /// Return results that do not match the `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndNot>> nots,

  /// Return results that match either `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndOr>> ors,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndCostCategory>,
            List<Map<String, dynamic>>
          >(
            costCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndCostCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nots':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndNot>,
            List<Map<String, dynamic>>
          >(
            nots,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndNot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ors':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndTag,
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
          GetCostCategoryRuleRuleAndAnd.fromMap,
        ),
      ),
      costCategories: pulumi.decodeInput(
        map['costCategories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndCostCategory.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndDimension.fromMap,
        ),
      ),
      nots: pulumi.decodeInput(
        map['nots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndNot.fromMap,
        ),
      ),
      ors: pulumi.decodeInput(
        map['ors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndOr.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndTag.fromMap,
        ),
      ),
    );
  }
}
