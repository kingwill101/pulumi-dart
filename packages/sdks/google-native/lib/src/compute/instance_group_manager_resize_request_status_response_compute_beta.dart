// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_resize_request_status_error_response_compute_beta.dart';

class const InstanceGroupManagerResizeRequestStatusResponseComputeBeta({
  /// Errors encountered during the queueing or provisioning phases of the ResizeRequest.
  required final pulumi.Input<
    InstanceGroupManagerResizeRequestStatusErrorResponseComputeBeta
  >
  error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerResizeRequestStatusErrorResponseComputeBeta,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        InstanceGroupManagerResizeRequestStatusErrorResponseComputeBeta.fromMap,
      ),
    );
  }
}
