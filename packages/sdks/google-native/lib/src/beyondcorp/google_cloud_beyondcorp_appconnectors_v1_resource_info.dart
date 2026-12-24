// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_appconnectors_v1_resource_info_status.dart';

/// ResourceInfo represents the information/status of an app connector resource. Such as: - remote_agent - container - runtime - appgateway - appconnector - appconnection - tunnel - logagent
class const GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo({
  /// Unique Id for the resource.
  required final pulumi.Input<String> id,

  /// Specific details for the resource. This is for internal use only.
  final pulumi.Input<Map<String, String>?>? resource,

  /// Overall health status. Overall status is derived based on the status of each sub level resources.
  final pulumi.Input<GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoStatus?>?
  status,

  /// List of Info for the sub level resources.
  final pulumi.Input<List<GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo>?>?
  sub,

  /// The timestamp to collect the info. It is suggested to be set by the topmost level resource only.
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'resource': ?resource,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoStatus,
            String
          >(status, (value) => value.wireValue),
      'sub':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo>,
            List<Map<String, dynamic>>
          >(
            sub,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'time': ?time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeEnumOptionalInput(
        map['status'],
        GoogleCloudBeyondcorpAppconnectorsV1ResourceInfoStatus.fromValue,
      ),
      sub: pulumi.decodeOptionalInput(
        map['sub'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBeyondcorpAppconnectorsV1ResourceInfo.fromMap,
        ),
      ),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
