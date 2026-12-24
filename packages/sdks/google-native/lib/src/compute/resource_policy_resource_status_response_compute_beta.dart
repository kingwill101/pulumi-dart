// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_resource_status_instance_schedule_policy_status_response_compute_beta.dart';

/// Contains output only fields. Use this sub-message for all output fields set on ResourcePolicy. The internal structure of this "status" field should mimic the structure of ResourcePolicy proto specification.
class const ResourcePolicyResourceStatusResponseComputeBeta({
  /// Specifies a set of output values reffering to the instance_schedule_policy system status. This field should have the same name as corresponding policy field.
  required final pulumi.Input<
    ResourcePolicyResourceStatusInstanceSchedulePolicyStatusResponseComputeBeta
  >
  instanceSchedulePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSchedulePolicy':
          pulumi.Input.mapInputValue<
            ResourcePolicyResourceStatusInstanceSchedulePolicyStatusResponseComputeBeta,
            Map<String, dynamic>
          >(instanceSchedulePolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSchedulePolicy: pulumi.decodeObjectInput(
        map['instanceSchedulePolicy'],
        ResourcePolicyResourceStatusInstanceSchedulePolicyStatusResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
