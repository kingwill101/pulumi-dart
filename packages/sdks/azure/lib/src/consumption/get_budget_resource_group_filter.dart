// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_resource_group_filter_dimension.dart';
import 'get_budget_resource_group_filter_not.dart';
import 'get_budget_resource_group_filter_tag.dart';

class const GetBudgetResourceGroupFilter({
  /// A `dimension` block as defined below.
  required final pulumi.Input<List<GetBudgetResourceGroupFilterDimension>>
  dimensions,

  /// A `not` block as defined below.
  required final pulumi.Input<List<GetBudgetResourceGroupFilterNot>> nots,

  /// A `tag` block as defined below.
  required final pulumi.Input<List<GetBudgetResourceGroupFilterTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetBudgetResourceGroupFilterDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetResourceGroupFilterDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nots':
          pulumi.Input.mapInputValue<
            List<GetBudgetResourceGroupFilterNot>,
            List<Map<String, dynamic>>
          >(
            nots,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetResourceGroupFilterNot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetBudgetResourceGroupFilterTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetResourceGroupFilterTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetResourceGroupFilterDimension.fromMap,
        ),
      ),
      nots: pulumi.decodeInput(
        map['nots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetResourceGroupFilterNot.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetResourceGroupFilterTag.fromMap,
        ),
      ),
    );
  }
}
