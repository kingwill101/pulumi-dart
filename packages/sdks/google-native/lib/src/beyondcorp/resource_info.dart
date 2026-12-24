// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_info_status.dart';

/// ResourceInfo represents the information/status of the associated resource.
class const ResourceInfo({
  /// Unique Id for the resource.
  required final pulumi.Input<String> id,

  /// Specific details for the resource.
  final pulumi.Input<Map<String, String>?>? resource,

  /// Overall health status. Overall status is derived based on the status of each sub level resources.
  final pulumi.Input<ResourceInfoStatus?>? status,

  /// List of Info for the sub level resources.
  final pulumi.Input<List<ResourceInfo>?>? sub,

  /// The timestamp to collect the info. It is suggested to be set by the topmost level resource only.
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'resource': ?resource,
      'status': ?pulumi.Input.mapOptionalInputValue<ResourceInfoStatus, String>(
        status,
        (value) => value.wireValue,
      ),
      'sub':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceInfo>,
            List<Map<String, dynamic>>
          >(
            sub,
            (value) =>
                pulumi.Input.encodeList<ResourceInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
        ResourceInfoStatus.fromValue,
      ),
      sub: pulumi.decodeOptionalInput(
        map['sub'],
        (value) => pulumi.decodeObjectList(value, ResourceInfo.fromMap),
      ),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
