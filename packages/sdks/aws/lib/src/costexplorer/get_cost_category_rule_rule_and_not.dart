// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_rule_and_not_cost_category.dart';
import 'get_cost_category_rule_rule_and_not_dimension.dart';
import 'get_cost_category_rule_rule_and_not_tag.dart';

class const GetCostCategoryRuleRuleAndNot({
  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndNotCostCategory>>
  costCategories,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndNotDimension>>
  dimensions,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndNotTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategories':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndNotCostCategory>,
            List<Map<String, dynamic>>
          >(
            costCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndNotCostCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndNotDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndNotDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndNotTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndNotTag,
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
          GetCostCategoryRuleRuleAndNotCostCategory.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndNotDimension.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndNotTag.fromMap,
        ),
      ),
    );
  }
}
