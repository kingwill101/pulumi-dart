// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queued_resource_status_failed_data_error_errors_item_response.dart';

/// The error(s) that caused the QueuedResource to enter the FAILED state.
class const QueuedResourceStatusFailedDataErrorResponse({
  /// The array of errors encountered while processing this operation.
  required final pulumi.Input<
    List<QueuedResourceStatusFailedDataErrorErrorsItemResponse>
  >
  errors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            List<QueuedResourceStatusFailedDataErrorErrorsItemResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  QueuedResourceStatusFailedDataErrorErrorsItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          QueuedResourceStatusFailedDataErrorErrorsItemResponse.fromMap,
        ),
      ),
    );
  }
}
