// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_category_rule_rule_and_and.dart';
import 'cost_category_rule_rule_and_cost_category.dart';
import 'cost_category_rule_rule_and_dimension.dart';
import 'cost_category_rule_rule_and_not.dart';
import 'cost_category_rule_rule_and_or.dart';
import 'cost_category_rule_rule_and_tags.dart';

class const CostCategoryRuleRuleAnd({
  /// Return results that match both `Dimension` objects.
  final pulumi.Input<List<CostCategoryRuleRuleAndAnd>?>? ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See below.
  final pulumi.Input<CostCategoryRuleRuleAndCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See below.
  final pulumi.Input<CostCategoryRuleRuleAndDimension?>? dimension,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<CostCategoryRuleRuleAndNot?>? not,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<List<CostCategoryRuleRuleAndOr>?>? ors,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<CostCategoryRuleRuleAndTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<CostCategoryRuleRuleAndAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  CostCategoryRuleRuleAndAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleAndCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleAndDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleAndNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<CostCategoryRuleRuleAndOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  CostCategoryRuleRuleAndOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRuleAndTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) =>
            pulumi.decodeObjectList(value, CostCategoryRuleRuleAndAnd.fromMap),
      ),
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        CostCategoryRuleRuleAndCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        CostCategoryRuleRuleAndDimension.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        CostCategoryRuleRuleAndNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, CostCategoryRuleRuleAndOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        CostCategoryRuleRuleAndTags.fromMap,
      ),
    );
  }
}
