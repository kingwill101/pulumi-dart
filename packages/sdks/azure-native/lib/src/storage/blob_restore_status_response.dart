// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_restore_parameters_response.dart';

/// Blob restore status.
class const BlobRestoreStatusResponse({
  /// Failure reason when blob restore is failed.
  required final pulumi.Input<String> failureReason,

  /// Blob restore request parameters.
  required final pulumi.Input<BlobRestoreParametersResponse> parameters,

  /// Id for tracking blob restore request.
  required final pulumi.Input<String> restoreId,

  /// The status of blob restore progress. Possible values are: - InProgress: Indicates that blob restore is ongoing. - Complete: Indicates that blob restore has been completed successfully. - Failed: Indicates that blob restore is failed.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureReason': failureReason,
      'parameters':
          pulumi.Input.mapInputValue<
            BlobRestoreParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'restoreId': restoreId,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureReason: pulumi.decodeInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        BlobRestoreParametersResponse.fromMap,
      ),
      restoreId: pulumi.decodeInput(map['restoreId'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
