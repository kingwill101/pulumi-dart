// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_error_response.dart';

/// Defines the status config properties.
class const StatusConfigResponse({
  /// Object to transfer and persist errors that originate from the edge.
  required final pulumi.Input<StatusErrorResponse> error,

  /// A read-only timestamp indicating the last time the configuration has been modified from the perspective of the current actual (edge) state of the CRD. Edge would be the only writer of this value and would sync back up to the cloud.
  required final pulumi.Input<String> lastTransitionTime,

  /// A read-only incremental counter indicating the number of times the configuration has been modified from the perspective of the current actual (edge) state of the CRD. Edge would be the only writer of this value and would sync back up to the cloud. In steady state, this should equal version.
  required final pulumi.Input<double> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<StatusErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'lastTransitionTime': lastTransitionTime,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusErrorResponse.fromMap,
      ),
      lastTransitionTime: pulumi.decodeInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeNumber),
    );
  }
}
