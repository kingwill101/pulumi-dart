// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceInfo represents the information/status of the associated resource.
class const ResourceInfoResponse({
  /// Specific details for the resource.
  required final pulumi.Input<Map<String, String>> resource,

  /// Overall health status. Overall status is derived based on the status of each sub level resources.
  required final pulumi.Input<String> status,

  /// List of Info for the sub level resources.
  required final pulumi.Input<List<ResourceInfoResponse>> sub,

  /// The timestamp to collect the info. It is suggested to be set by the topmost level resource only.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource': resource,
      'status': status,
      'sub':
          pulumi.Input.mapInputValue<
            List<ResourceInfoResponse>,
            List<Map<String, dynamic>>
          >(
            sub,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceInfoResponse,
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
        (value) => pulumi.decodeObjectList(value, ResourceInfoResponse.fromMap),
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
