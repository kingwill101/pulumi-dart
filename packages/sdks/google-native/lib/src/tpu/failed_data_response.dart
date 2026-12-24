// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// Further data for the failed state.
class const FailedDataResponse({
  /// The error that caused the queued resource to enter the FAILED state.
  required final pulumi.Input<StatusResponse> error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(map['error'], StatusResponse.fromMap),
    );
  }
}
