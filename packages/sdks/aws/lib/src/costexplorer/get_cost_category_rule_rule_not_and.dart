// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_rule_not_and_cost_category.dart';
import 'get_cost_category_rule_rule_not_and_dimension.dart';
import 'get_cost_category_rule_rule_not_and_tag.dart';

class const GetCostCategoryRuleRuleNotAnd({
  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotAndCostCategory>>
  costCategories,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotAndDimension>>
  dimensions,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleNotAndTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategories':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotAndCostCategory>,
            List<Map<String, dynamic>>
          >(
            costCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotAndCostCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotAndDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotAndDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleNotAndTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleNotAndTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategories: pulumi.decodeInput(
        map['costCategories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotAndCostCategory.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotAndDimension.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleNotAndTag.fromMap,
        ),
      ),
    );
  }
}
