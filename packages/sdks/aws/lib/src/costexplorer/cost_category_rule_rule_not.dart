// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_category_rule_rule_not_and.dart';
import 'cost_category_rule_rule_not_cost_category.dart';
import 'cost_category_rule_rule_not_dimension.dart';
import 'cost_category_rule_rule_not_not.dart';
import 'cost_category_rule_rule_not_or.dart';
import 'cost_category_rule_rule_not_tags.dart';

class const CostCategoryRuleRuleNot({
  /// Return results that match both `Dimension` objects.
  final pulumi.Input<List<CostCategoryRuleRuleNotAnd>?>? ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  final pulumi.Input<CostCategoryRuleRuleNotCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  final pulumi.Input<CostCategoryRuleRuleNotDimension?>? dimension,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<CostCategoryRuleRuleNotNot?>? not,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<List<CostCategoryRuleRuleNotOr>?>? ors,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<CostCategoryRuleRuleNotTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<CostCategoryRuleRuleNotAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  CostCategoryRuleRuleNotAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNotCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNotDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNotNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<CostCategoryRuleRuleNotOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  CostCategoryRuleRuleNotOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleNotTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) =>
            pulumi.decodeObjectList(value, CostCategoryRuleRuleNotAnd.fromMap),
      ),
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        CostCategoryRuleRuleNotCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        CostCategoryRuleRuleNotDimension.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        CostCategoryRuleRuleNotNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, CostCategoryRuleRuleNotOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        CostCategoryRuleRuleNotTags.fromMap,
      ),
    );
  }
}
