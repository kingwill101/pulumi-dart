// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_resize_request_status_error_errors_item_error_details_item_response_compute_beta.dart';

class const InstanceGroupManagerResizeRequestStatusErrorErrorsItemResponseComputeBeta({
  /// The error type identifier for this error.
  required final pulumi.Input<String> code,

  /// An optional list of messages that contain the error details. There is a set of defined message types to use for providing details.The syntax depends on the error code. For example, QuotaExceededInfo will have details when the error code is QUOTA_EXCEEDED.
  required final pulumi.Input<
    List<
      InstanceGroupManagerResizeRequestStatusErrorErrorsItemErrorDetailsItemResponseComputeBeta
    >
  >
  errorDetails,

  /// Indicates the field in the request that caused the error. This property is optional.
  required final pulumi.Input<String> location,

  /// An optional, human-readable error message.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'errorDetails':
          pulumi.Input.mapInputValue<
            List<
              InstanceGroupManagerResizeRequestStatusErrorErrorsItemErrorDetailsItemResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            errorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerResizeRequestStatusErrorErrorsItemErrorDetailsItemResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': location,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      errorDetails: pulumi.decodeInput(
        map['errorDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerResizeRequestStatusErrorErrorsItemErrorDetailsItemResponseComputeBeta
              .fromMap,
        ),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
