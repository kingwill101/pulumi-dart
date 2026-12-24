// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_status_response_dialogflow_v2beta1.dart';

/// The status of a reload attempt.
class const GoogleCloudDialogflowV2beta1DocumentReloadStatusResponse({
  /// The status of a reload attempt or the initial load.
  required final pulumi.Input<GoogleRpcStatusResponseDialogflowV2beta1> status,

  /// The time of a reload attempt. This reload may have been triggered automatically or manually and may not have succeeded.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponseDialogflowV2beta1,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeObjectInput(
        map['status'],
        GoogleRpcStatusResponseDialogflowV2beta1.fromMap,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
