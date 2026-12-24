// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_resource_group_filter_not_dimension.dart';
import 'get_budget_resource_group_filter_not_tag.dart';

class const GetBudgetResourceGroupFilterNot({
  /// A `dimension` block as defined below.
  required final pulumi.Input<List<GetBudgetResourceGroupFilterNotDimension>>
  dimensions,

  /// A `tag` block as defined below.
  required final pulumi.Input<List<GetBudgetResourceGroupFilterNotTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetBudgetResourceGroupFilterNotDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetResourceGroupFilterNotDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetBudgetResourceGroupFilterNotTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetResourceGroupFilterNotTag,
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
          GetBudgetResourceGroupFilterNotDimension.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetResourceGroupFilterNotTag.fromMap,
        ),
      ),
    );
  }
}
