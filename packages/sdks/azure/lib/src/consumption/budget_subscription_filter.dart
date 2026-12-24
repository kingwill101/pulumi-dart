// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_subscription_filter_dimension.dart';
import 'budget_subscription_filter_tag.dart';

class const BudgetSubscriptionFilter({
  /// One or more `dimension` blocks as defined below to filter the budget on.
  final pulumi.Input<List<BudgetSubscriptionFilterDimension>?>? dimensions,

  /// One or more `tag` blocks as defined below to filter the budget on.
  final pulumi.Input<List<BudgetSubscriptionFilterTag>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetSubscriptionFilterDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetSubscriptionFilterDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetSubscriptionFilterTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetSubscriptionFilterTag,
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
          BudgetSubscriptionFilterDimension.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetSubscriptionFilterTag.fromMap),
      ),
    );
  }
}
