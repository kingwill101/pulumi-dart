// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_resize_request_status_error_response.dart';
import 'queuing_policy_response.dart';

class const InstanceGroupManagerResizeRequestStatusResponse({
  /// Errors encountered during the queueing or provisioning phases of the ResizeRequest.
  required final pulumi.Input<
    InstanceGroupManagerResizeRequestStatusErrorResponse
  >
  error,

  /// Constraints for the time when the instances start provisioning. Always exposed as absolute time.
  required final pulumi.Input<QueuingPolicyResponse> queuingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerResizeRequestStatusErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'queuingPolicy':
          pulumi.Input.mapInputValue<
            QueuingPolicyResponse,
            Map<String, dynamic>
          >(queuingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        InstanceGroupManagerResizeRequestStatusErrorResponse.fromMap,
      ),
      queuingPolicy: pulumi.decodeObjectInput(
        map['queuingPolicy'],
        QueuingPolicyResponse.fromMap,
      ),
    );
  }
}
