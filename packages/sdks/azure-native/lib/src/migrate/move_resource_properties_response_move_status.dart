// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_status_response.dart';
import 'move_resource_error_response.dart';

/// Defines the move resource status.
class const MoveResourcePropertiesResponseMoveStatus({
  /// An error response from the azure resource mover service.
  final pulumi.Input<MoveResourceErrorResponse?>? errors,

  /// Defines the job status.
  final pulumi.Input<JobStatusResponse?>? jobStatus,

  /// Defines the MoveResource states.
  required final pulumi.Input<String> moveState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            MoveResourceErrorResponse,
            Map<String, dynamic>
          >(errors, (value) => value.toMap()),
      'jobStatus':
          ?pulumi.Input.mapOptionalInputValue<
            JobStatusResponse,
            Map<String, dynamic>
          >(jobStatus, (value) => value.toMap()),
      'moveState': moveState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalObjectInput(
        map['errors'],
        MoveResourceErrorResponse.fromMap,
      ),
      jobStatus: pulumi.decodeOptionalObjectInput(
        map['jobStatus'],
        JobStatusResponse.fromMap,
      ),
      moveState: pulumi.decodeInput(map['moveState'], pulumi.decodeString),
    );
  }
}
