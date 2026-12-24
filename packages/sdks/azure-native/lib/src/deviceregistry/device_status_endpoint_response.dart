// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_error_response.dart';

/// Defines the device status properties.
class const DeviceStatusEndpointResponse({
  /// Defines the error related to this endpoint.
  required final pulumi.Input<StatusErrorResponse> error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<StatusErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusErrorResponse.fromMap,
      ),
    );
  }
}
