// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduling_node_affinity_operator_vmmigration_v1alpha1.dart';

/// Node Affinity: the configuration of desired nodes onto which this Instance could be scheduled. Based on https://cloud.google.com/compute/docs/reference/rest/v1/instances/setScheduling
class const SchedulingNodeAffinityVmmigrationV1alpha1({
  /// The label key of Node resource to reference.
  final pulumi.Input<String?>? key,

  /// The operator to use for the node resources specified in the `values` parameter.
  final pulumi.Input<SchedulingNodeAffinityOperatorVmmigrationV1alpha1?>?
  operator,

  /// Corresponds to the label values of Node resource.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'operator':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingNodeAffinityOperatorVmmigrationV1alpha1,
            String
          >(operator, (value) => value.wireValue),
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeEnumOptionalInput(
        map['operator'],
        SchedulingNodeAffinityOperatorVmmigrationV1alpha1.fromValue,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
