// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_policy_preserved_state_response_compute_beta.dart';

class const StatefulPolicyResponseComputeBeta({
  required final pulumi.Input<StatefulPolicyPreservedStateResponseComputeBeta>
  preservedState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preservedState':
          pulumi.Input.mapInputValue<
            StatefulPolicyPreservedStateResponseComputeBeta,
            Map<String, dynamic>
          >(preservedState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preservedState: pulumi.decodeObjectInput(
        map['preservedState'],
        StatefulPolicyPreservedStateResponseComputeBeta.fromMap,
      ),
    );
  }
}
