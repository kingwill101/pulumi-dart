// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// A record of an attempt to create a compilation result for this release config.
class const ScheduledReleaseRecordResponse({
  /// The name of the created compilation result, if one was successfully created. Must be in the format `projects/*/locations/*/repositories/*/compilationResults/*`.
  required final pulumi.Input<String> compilationResult,

  /// The error status encountered upon this attempt to create the compilation result, if the attempt was unsuccessful.
  required final pulumi.Input<StatusResponse> errorStatus,

  /// The timestamp of this release attempt.
  required final pulumi.Input<String> releaseTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compilationResult': compilationResult,
      'errorStatus':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            errorStatus,
            (value) => value.toMap(),
          ),
      'releaseTime': releaseTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compilationResult: pulumi.decodeInput(
        map['compilationResult'],
        pulumi.decodeString,
      ),
      errorStatus: pulumi.decodeObjectInput(
        map['errorStatus'],
        StatusResponse.fromMap,
      ),
      releaseTime: pulumi.decodeInput(map['releaseTime'], pulumi.decodeString),
    );
  }
}
