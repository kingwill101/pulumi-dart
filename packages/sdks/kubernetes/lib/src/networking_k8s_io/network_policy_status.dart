// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/condition.dart';

/// NetworkPolicyStatus describe the current state of the NetworkPolicy.
class const NetworkPolicyStatus({
  /// Conditions holds an array of metav1.Condition that describe the state of the NetworkPolicy. Current service state
  final pulumi.Input<List<Condition>?>? conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Condition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) => pulumi.Input.encodeList<Condition, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, Condition.fromMap),
      ),
    );
  }
}
