// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_policy_preserved_state_compute_v1.dart';

class const StatefulPolicyComputeV1({
  final pulumi.Input<StatefulPolicyPreservedStateComputeV1?>? preservedState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preservedState':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulPolicyPreservedStateComputeV1,
            Map<String, dynamic>
          >(preservedState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preservedState: pulumi.decodeOptionalObjectInput(
        map['preservedState'],
        StatefulPolicyPreservedStateComputeV1.fromMap,
      ),
    );
  }
}
