// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Source resources for cost allocation
class const SourceCostAllocationResourceResponse({
  /// If resource type is dimension, this must be either ResourceGroupName or SubscriptionId. If resource type is tag, this must be a valid Azure tag
  required final pulumi.Input<String> name,

  /// Type of resources contained in this cost allocation rule
  required final pulumi.Input<String> resourceType,

  /// Source Resources for cost allocation. This list cannot contain more than 25 values.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceType': resourceType,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
