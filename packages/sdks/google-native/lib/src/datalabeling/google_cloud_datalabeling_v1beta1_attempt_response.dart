// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_status_response.dart';

/// Records a failed evaluation job run.
class const GoogleCloudDatalabelingV1beta1AttemptResponse({
  required final pulumi.Input<String> attemptTime,

  /// Details of errors that occurred.
  required final pulumi.Input<List<GoogleRpcStatusResponse>> partialFailures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attemptTime': attemptTime,
      'partialFailures':
          pulumi.Input.mapInputValue<
            List<GoogleRpcStatusResponse>,
            List<Map<String, dynamic>>
          >(
            partialFailures,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleRpcStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attemptTime: pulumi.decodeInput(map['attemptTime'], pulumi.decodeString),
      partialFailures: pulumi.decodeInput(
        map['partialFailures'],
        (value) =>
            pulumi.decodeObjectList(value, GoogleRpcStatusResponse.fromMap),
      ),
    );
  }
}
