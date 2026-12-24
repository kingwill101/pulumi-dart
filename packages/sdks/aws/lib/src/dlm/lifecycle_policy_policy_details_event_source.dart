// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_event_source_parameters.dart';

class const LifecyclePolicyPolicyDetailsEventSource({
  required final pulumi.Input<LifecyclePolicyPolicyDetailsEventSourceParameters>
  parameters,

  /// The source of the event. Currently only managed CloudWatch Events rules are supported. Valid values are `MANAGED_CWE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetailsEventSourceParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        LifecyclePolicyPolicyDetailsEventSourceParameters.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
