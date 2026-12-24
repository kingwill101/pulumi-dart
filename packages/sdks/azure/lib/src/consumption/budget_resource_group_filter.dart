// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_resource_group_filter_dimension.dart';
import 'budget_resource_group_filter_tag.dart';

class const BudgetResourceGroupFilter({
  /// One or more `dimension` blocks as defined below to filter the budget on.
  final pulumi.Input<List<BudgetResourceGroupFilterDimension>?>? dimensions,

  /// One or more `tag` blocks as defined below to filter the budget on.
  final pulumi.Input<List<BudgetResourceGroupFilterTag>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetResourceGroupFilterDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetResourceGroupFilterDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetResourceGroupFilterTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetResourceGroupFilterTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          BudgetResourceGroupFilterDimension.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          BudgetResourceGroupFilterTag.fromMap,
        ),
      ),
    );
  }
}
