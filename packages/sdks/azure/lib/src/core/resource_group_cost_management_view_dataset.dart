// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_group_cost_management_view_dataset_aggregation.dart';
import 'resource_group_cost_management_view_dataset_grouping.dart';
import 'resource_group_cost_management_view_dataset_sorting.dart';

class const ResourceGroupCostManagementViewDataset({
  /// One or more `aggregation` blocks as defined above.
  required final pulumi.Input<
    List<ResourceGroupCostManagementViewDatasetAggregation>
  >
  aggregations,

  /// The granularity of rows in the report. Possible values are `Daily` and `Monthly`.
  required final pulumi.Input<String> granularity,

  /// One or more `grouping` blocks as defined below.
  final pulumi.Input<List<ResourceGroupCostManagementViewDatasetGrouping>?>?
  groupings,

  /// One or more `sorting` blocks as defined below, containing the order by expression to be used in the report
  final pulumi.Input<List<ResourceGroupCostManagementViewDatasetSorting>?>?
  sortings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregations':
          pulumi.Input.mapInputValue<
            List<ResourceGroupCostManagementViewDatasetAggregation>,
            List<Map<String, dynamic>>
          >(
            aggregations,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceGroupCostManagementViewDatasetAggregation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'granularity': granularity,
      'groupings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceGroupCostManagementViewDatasetGrouping>,
            List<Map<String, dynamic>>
          >(
            groupings,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceGroupCostManagementViewDatasetGrouping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sortings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceGroupCostManagementViewDatasetSorting>,
            List<Map<String, dynamic>>
          >(
            sortings,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceGroupCostManagementViewDatasetSorting,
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
          ResourceGroupCostManagementViewDatasetAggregation.fromMap,
        ),
      ),
      granularity: pulumi.decodeInput(map['granularity'], pulumi.decodeString),
      groupings: pulumi.decodeOptionalInput(
        map['groupings'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceGroupCostManagementViewDatasetGrouping.fromMap,
        ),
      ),
      sortings: pulumi.decodeOptionalInput(
        map['sortings'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceGroupCostManagementViewDatasetSorting.fromMap,
        ),
      ),
    );
  }
}
