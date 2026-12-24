// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_status_response.dart';

/// The status of a reload attempt.
class const GoogleCloudDialogflowV2DocumentReloadStatusResponse({
  /// The status of a reload attempt or the initial load.
  required final pulumi.Input<GoogleRpcStatusResponse> status,

  /// The time of a reload attempt. This reload may have been triggered automatically or manually and may not have succeeded.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeObjectInput(
        map['status'],
        GoogleRpcStatusResponse.fromMap,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
