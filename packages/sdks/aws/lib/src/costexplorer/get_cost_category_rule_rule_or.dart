// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_rule_or_and.dart';
import 'get_cost_category_rule_rule_or_cost_category.dart';
import 'get_cost_category_rule_rule_or_dimension.dart';
import 'get_cost_category_rule_rule_or_not.dart';
import 'get_cost_category_rule_rule_or_or.dart';
import 'get_cost_category_rule_rule_or_tag.dart';

class const GetCostCategoryRuleRuleOr({
  /// Return results that match both `Dimension` objects.
  required final pulumi.Input<List<GetCostCategoryRuleRuleOrAnd>> ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleOrCostCategory>>
  costCategories,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleOrDimension>>
  dimensions,

  /// Return results that do not match the `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleOrNot>> nots,

  /// Return results that match either `Dimension` object.
  required final pulumi.Input<List<GetCostCategoryRuleRuleOrOr>> ors,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleOrTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleOrAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleOrAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleOrCostCategory>,
            List<Map<String, dynamic>>
          >(
            costCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleOrCostCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleOrDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleOrDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nots':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleOrNot>,
            List<Map<String, dynamic>>
          >(
            nots,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleOrNot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ors':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleOrOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleOrOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleOrTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleOrTag,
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
          GetCostCategoryRuleRuleOrAnd.fromMap,
        ),
      ),
      costCategories: pulumi.decodeInput(
        map['costCategories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleOrCostCategory.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleOrDimension.fromMap,
        ),
      ),
      nots: pulumi.decodeInput(
        map['nots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleOrNot.fromMap,
        ),
      ),
      ors: pulumi.decodeInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, GetCostCategoryRuleRuleOrOr.fromMap),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleOrTag.fromMap,
        ),
      ),
    );
  }
}
