// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_status_response.dart';

/// Details information about an error encountered during job execution or the results of an unsuccessful activation of the JobTrigger.
class const GooglePrivacyDlpV2ErrorResponse({
  /// Detailed error codes and messages.
  required final pulumi.Input<GoogleRpcStatusResponse> details,

  /// The times the error occurred. List includes the oldest timestamp and the last 9 timestamps.
  required final pulumi.Input<List<String>> timestamps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponse,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'timestamps': timestamps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeObjectInput(
        map['details'],
        GoogleRpcStatusResponse.fromMap,
      ),
      timestamps: pulumi.decodeInput(
        map['timestamps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
