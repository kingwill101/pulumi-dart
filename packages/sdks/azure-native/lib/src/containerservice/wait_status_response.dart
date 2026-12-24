// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_status_response.dart';

/// The status of the wait duration.
class const WaitStatusResponse({
  /// The status of the wait duration.
  required final pulumi.Input<UpdateStatusResponse> status,

  /// The wait duration configured in seconds.
  required final pulumi.Input<int> waitDurationInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status':
          pulumi.Input.mapInputValue<
            UpdateStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'waitDurationInSeconds': waitDurationInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeObjectInput(
        map['status'],
        UpdateStatusResponse.fromMap,
      ),
      waitDurationInSeconds: pulumi.decodeInput(
        map['waitDurationInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
