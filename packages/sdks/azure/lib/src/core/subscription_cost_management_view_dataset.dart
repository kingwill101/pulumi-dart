// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_cost_management_view_dataset_aggregation.dart';
import 'subscription_cost_management_view_dataset_grouping.dart';
import 'subscription_cost_management_view_dataset_sorting.dart';

class const SubscriptionCostManagementViewDataset({
  /// One or more `aggregation` blocks as defined above.
  required final pulumi.Input<
    List<SubscriptionCostManagementViewDatasetAggregation>
  >
  aggregations,

  /// The granularity of rows in the report. Possible values are `Daily` and `Monthly`.
  required final pulumi.Input<String> granularity,

  /// One or more `grouping` blocks as defined below.
  final pulumi.Input<List<SubscriptionCostManagementViewDatasetGrouping>?>?
  groupings,

  /// One or more `sorting` blocks as defined below, containing the order by expression to be used in the report
  final pulumi.Input<List<SubscriptionCostManagementViewDatasetSorting>?>?
  sortings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregations':
          pulumi.Input.mapInputValue<
            List<SubscriptionCostManagementViewDatasetAggregation>,
            List<Map<String, dynamic>>
          >(
            aggregations,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionCostManagementViewDatasetAggregation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'granularity': granularity,
      'groupings':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionCostManagementViewDatasetGrouping>,
            List<Map<String, dynamic>>
          >(
            groupings,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionCostManagementViewDatasetGrouping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sortings':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionCostManagementViewDatasetSorting>,
            List<Map<String, dynamic>>
          >(
            sortings,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionCostManagementViewDatasetSorting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregations: pulumi.decodeInput(
        map['aggregations'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionCostManagementViewDatasetAggregation.fromMap,
        ),
      ),
      granularity: pulumi.decodeInput(map['granularity'], pulumi.decodeString),
      groupings: pulumi.decodeOptionalInput(
        map['groupings'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionCostManagementViewDatasetGrouping.fromMap,
        ),
      ),
      sortings: pulumi.decodeOptionalInput(
        map['sortings'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionCostManagementViewDatasetSorting.fromMap,
        ),
      ),
    );
  }
}
