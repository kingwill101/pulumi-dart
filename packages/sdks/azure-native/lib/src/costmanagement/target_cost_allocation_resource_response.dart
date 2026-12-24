// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_allocation_proportion_response.dart';

/// Target resources for cost allocation.
class const TargetCostAllocationResourceResponse({
  /// If resource type is dimension, this must be either ResourceGroupName or SubscriptionId. If resource type is tag, this must be a valid Azure tag
  required final pulumi.Input<String> name,

  /// Method of cost allocation for the rule
  required final pulumi.Input<String> policyType,

  /// Type of resources contained in this cost allocation rule
  required final pulumi.Input<String> resourceType,

  /// Target resources for cost allocation. This list cannot contain more than 25 values.
  required final pulumi.Input<List<CostAllocationProportionResponse>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'policyType': policyType,
      'resourceType': resourceType,
      'values':
          pulumi.Input.mapInputValue<
            List<CostAllocationProportionResponse>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  CostAllocationProportionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyType: pulumi.decodeInput(map['policyType'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          CostAllocationProportionResponse.fromMap,
        ),
      ),
    );
  }
}
