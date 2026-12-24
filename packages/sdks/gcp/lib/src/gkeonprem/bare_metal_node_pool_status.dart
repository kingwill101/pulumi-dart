// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_node_pool_status_condition.dart';

class const BareMetalNodePoolStatus({
  /// (Output)
  /// ResourceConditions provide a standard mechanism for higher-level status reporting from user cluster controller.
  /// Structure is documented below.
  final pulumi.Input<List<BareMetalNodePoolStatusCondition>?>? conditions,

  /// (Output)
  /// Human-friendly representation of the error message from the user cluster
  /// controller. The error message can be temporary as the user cluster
  /// controller creates a cluster or node pool. If the error message persists
  /// for a longer period of time, it can be used to surface error message to
  /// indicate real problems requiring user intervention.
  final pulumi.Input<String?>? errorMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalNodePoolStatusCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalNodePoolStatusCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errorMessage': ?errorMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalNodePoolStatusCondition.fromMap,
        ),
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
