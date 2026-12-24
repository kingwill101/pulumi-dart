// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_subscription_filter_dimension.dart';
import 'get_budget_subscription_filter_not.dart';
import 'get_budget_subscription_filter_tag.dart';

class const GetBudgetSubscriptionFilter({
  /// A `dimension` block as defined above.
  required final pulumi.Input<List<GetBudgetSubscriptionFilterDimension>>
  dimensions,

  /// A `not` block as defined below.
  required final pulumi.Input<List<GetBudgetSubscriptionFilterNot>> nots,

  /// A `tag` block as defined below.
  required final pulumi.Input<List<GetBudgetSubscriptionFilterTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetBudgetSubscriptionFilterDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetSubscriptionFilterDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nots':
          pulumi.Input.mapInputValue<
            List<GetBudgetSubscriptionFilterNot>,
            List<Map<String, dynamic>>
          >(
            nots,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetSubscriptionFilterNot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetBudgetSubscriptionFilterTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetSubscriptionFilterTag,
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
          GetBudgetSubscriptionFilterDimension.fromMap,
        ),
      ),
      nots: pulumi.decodeInput(
        map['nots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetSubscriptionFilterNot.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetSubscriptionFilterTag.fromMap,
        ),
      ),
    );
  }
}
