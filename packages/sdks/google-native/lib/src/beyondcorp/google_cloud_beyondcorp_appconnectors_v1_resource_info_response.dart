// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceInfo represents the information/status of an app connector resource. Such as: - remote_agent - container - runtime - appgateway - appconnector - appconnection - tunnel - logagent
class const GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoResponse({
  /// Specific details for the resource. This is for internal use only.
  required final pulumi.Input<Map<String, String>> resource,

  /// Overall health status. Overall status is derived based on the status of each sub level resources.
  required final pulumi.Input<String> status,

  /// List of Info for the sub level resources.
  required final pulumi.Input<
    List<GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoResponse>
  >
  sub,

  /// The timestamp to collect the info. It is suggested to be set by the topmost level resource only.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource': resource,
      'status': status,
      'sub':
          pulumi.Input.mapInputValue<
            List<GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoResponse>,
            List<Map<String, dynamic>>
          >(
            sub,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeInput(
        map['resource'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      sub: pulumi.decodeInput(
        map['sub'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoResponse.fromMap,
        ),
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
