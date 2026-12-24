// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_subscription_filter_not_dimension.dart';
import 'get_budget_subscription_filter_not_tag.dart';

class const GetBudgetSubscriptionFilterNot({
  /// A `dimension` block as defined above.
  required final pulumi.Input<List<GetBudgetSubscriptionFilterNotDimension>>
  dimensions,

  /// A `tag` block as defined below.
  required final pulumi.Input<List<GetBudgetSubscriptionFilterNotTag>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetBudgetSubscriptionFilterNotDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetSubscriptionFilterNotDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          pulumi.Input.mapInputValue<
            List<GetBudgetSubscriptionFilterNotTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetSubscriptionFilterNotTag,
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
          GetBudgetSubscriptionFilterNotDimension.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetSubscriptionFilterNotTag.fromMap,
        ),
      ),
    );
  }
}
