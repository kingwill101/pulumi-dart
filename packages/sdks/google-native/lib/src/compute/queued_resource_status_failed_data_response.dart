// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queued_resource_status_failed_data_error_response.dart';

/// Additional status detail for the FAILED state.
class const QueuedResourceStatusFailedDataResponse({
  /// The error(s) that caused the QueuedResource to enter the FAILED state.
  required final pulumi.Input<QueuedResourceStatusFailedDataErrorResponse>
  error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            QueuedResourceStatusFailedDataErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        QueuedResourceStatusFailedDataErrorResponse.fromMap,
      ),
    );
  }
}
