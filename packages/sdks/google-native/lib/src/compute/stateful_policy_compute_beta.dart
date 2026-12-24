// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_policy_preserved_state_compute_beta.dart';

class const StatefulPolicyComputeBeta({
  final pulumi.Input<StatefulPolicyPreservedStateComputeBeta?>? preservedState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preservedState':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulPolicyPreservedStateComputeBeta,
            Map<String, dynamic>
          >(preservedState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preservedState: pulumi.decodeOptionalObjectInput(
        map['preservedState'],
        StatefulPolicyPreservedStateComputeBeta.fromMap,
      ),
    );
  }
}
