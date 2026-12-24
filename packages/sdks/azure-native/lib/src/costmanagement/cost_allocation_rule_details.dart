// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_cost_allocation_resource.dart';
import 'target_cost_allocation_resource.dart';

/// Resource details of the cost allocation rule
class const CostAllocationRuleDetails({
  /// Source resources for cost allocation. At this time, this list can contain no more than one element.
  final pulumi.Input<List<SourceCostAllocationResource>?>? sourceResources,

  /// Target resources for cost allocation. At this time, this list can contain no more than one element.
  final pulumi.Input<List<TargetCostAllocationResource>?>? targetResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<SourceCostAllocationResource>,
            List<Map<String, dynamic>>
          >(
            sourceResources,
            (value) =>
                pulumi.Input.encodeList<
                  SourceCostAllocationResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetCostAllocationResource>,
            List<Map<String, dynamic>>
          >(
            targetResources,
            (value) =>
                pulumi.Input.encodeList<
                  TargetCostAllocationResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceResources: pulumi.decodeOptionalInput(
        map['sourceResources'],
        (value) => pulumi.decodeObjectList(
          value,
          SourceCostAllocationResource.fromMap,
        ),
      ),
      targetResources: pulumi.decodeOptionalInput(
        map['targetResources'],
        (value) => pulumi.decodeObjectList(
          value,
          TargetCostAllocationResource.fromMap,
        ),
      ),
    );
  }
}
