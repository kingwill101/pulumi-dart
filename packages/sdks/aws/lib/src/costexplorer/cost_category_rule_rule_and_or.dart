// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_category_rule_rule_and_or_cost_category.dart';
import 'cost_category_rule_rule_and_or_dimension.dart';
import 'cost_category_rule_rule_and_or_tags.dart';

class const CostCategoryRuleRuleAndOr({
  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  final pulumi.Input<CostCategoryRuleRuleAndOrCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  final pulumi.Input<CostCategoryRuleRuleAndOrDimension?>? dimension,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<CostCategoryRuleRuleAndOrTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleAndOrCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleAndOrDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleAndOrTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        CostCategoryRuleRuleAndOrCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        CostCategoryRuleRuleAndOrDimension.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        CostCategoryRuleRuleAndOrTags.fromMap,
      ),
    );
  }
}
