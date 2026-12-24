// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_rule_and_or_cost_category.dart';
import 'get_cost_category_rule_rule_and_or_dimension.dart';
import 'get_cost_category_rule_rule_and_or_tag.dart';

class const GetCostCategoryRuleRuleAndOr({
  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndOrCostCategory>>
  costCategories,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndOrDimension>>
  dimensions,

  /// Configuration block for the specific `Tag` to use for `Expression`. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRuleAndOrTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategories':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndOrCostCategory>,
            List<Map<String, dynamic>>
          >(
            costCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndOrCostCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndOrDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndOrDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRuleAndOrTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRuleAndOrTag,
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
          GetCostCategoryRuleRuleAndOrCostCategory.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndOrDimension.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleRuleAndOrTag.fromMap,
        ),
      ),
    );
  }
}
