// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_allocation_proportion.dart';

/// Target resources for cost allocation.
class const TargetCostAllocationResource({
  /// If resource type is dimension, this must be either ResourceGroupName or SubscriptionId. If resource type is tag, this must be a valid Azure tag
  required final pulumi.Input<String> name,

  /// Method of cost allocation for the rule
  required final pulumi.Input<dynamic> policyType,

  /// Type of resources contained in this cost allocation rule
  required final pulumi.Input<dynamic> resourceType,

  /// Target resources for cost allocation. This list cannot contain more than 25 values.
  required final pulumi.Input<List<CostAllocationProportion>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'policyType': policyType,
      'resourceType': resourceType,
      'values':
          pulumi.Input.mapInputValue<
            List<CostAllocationProportion>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  CostAllocationProportion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyType: pulumi.decodeInput(map['policyType'], (value) => value),
      resourceType: pulumi.decodeInput(map['resourceType'], (value) => value),
      values: pulumi.decodeInput(
        map['values'],
        (value) =>
            pulumi.decodeObjectList(value, CostAllocationProportion.fromMap),
      ),
    );
  }
}
