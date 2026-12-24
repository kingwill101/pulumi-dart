// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_category_rule_rule_not_and_cost_category.dart';
import 'cost_category_rule_rule_not_and_dimension.dart';
import 'cost_category_rule_rule_not_and_tags.dart';

class const CostCategoryRuleRuleNotAnd({
  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  final pulumi.Input<CostCategoryRuleRuleNotAndCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  final pulumi.Input<CostCategoryRuleRuleNotAndDimension?>? dimension,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<CostCategoryRuleRuleNotAndTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNotAndCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNotAndDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNotAndTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        CostCategoryRuleRuleNotAndCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        CostCategoryRuleRuleNotAndDimension.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        CostCategoryRuleRuleNotAndTags.fromMap,
      ),
    );
  }
}
