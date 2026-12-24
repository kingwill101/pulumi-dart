// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_policy_preserved_state_response.dart';

class const StatefulPolicyResponse({
  required final pulumi.Input<StatefulPolicyPreservedStateResponse>
  preservedState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preservedState':
          pulumi.Input.mapInputValue<
            StatefulPolicyPreservedStateResponse,
            Map<String, dynamic>
          >(preservedState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preservedState: pulumi.decodeObjectInput(
        map['preservedState'],
        StatefulPolicyPreservedStateResponse.fromMap,
      ),
    );
  }
}
