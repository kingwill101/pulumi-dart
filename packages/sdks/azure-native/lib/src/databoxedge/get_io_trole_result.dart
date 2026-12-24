// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_resource_response.dart';
import 'io_tdevice_info_response.dart';
import 'io_tedge_agent_info_response.dart';
import 'mount_point_map_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIoTRole.
class const GetIoTRoleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource allocation
  final ComputeResourceResponse? computeResource,

  /// Host OS supported by the IoT role.
  final String? hostPlatform,

  /// Platform where the Iot runtime is hosted.
  final String? hostPlatformType,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// IoT device metadata to which data box edge device needs to be connected.
  final IoTDeviceInfoResponse? ioTDeviceDetails,

  /// Iot edge agent details to download the agent and bootstrap iot runtime.
  final IoTEdgeAgentInfoResponse? ioTEdgeAgentInfo,

  /// IoT edge device to which the IoT role needs to be configured.
  final IoTDeviceInfoResponse? ioTEdgeDeviceDetails,

  /// Role type.
  /// Expected value is 'IOT'.
  final String? kind,

  /// The object name.
  final String? name,

  /// Role status.
  final String? roleStatus,

  /// Mount points of shares in role(s).
  final List<MountPointMapResponse>? shareMappings,

  /// Metadata pertaining to creation and last modification of Role
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'computeResource': ?computeResource?.toMap(),
      'hostPlatform': ?hostPlatform,
      'hostPlatformType': ?hostPlatformType,
      'id': ?id,
      'ioTDeviceDetails': ?ioTDeviceDetails?.toMap(),
      'ioTEdgeAgentInfo': ?ioTEdgeAgentInfo?.toMap(),
      'ioTEdgeDeviceDetails': ?ioTEdgeDeviceDetails?.toMap(),
      'kind': ?kind,
      'name': ?name,
      'roleStatus': ?roleStatus,
      'shareMappings': ?switch (shareMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<MountPointMapResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      computeResource: pulumi.decodeNullableObject(
        map['computeResource'],
        ComputeResourceResponse.fromMap,
      ),
      hostPlatform: pulumi.decodeOptional(
        map['hostPlatform'],
        pulumi.decodeString,
      ),
      hostPlatformType: pulumi.decodeOptional(
        map['hostPlatformType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ioTDeviceDetails: pulumi.decodeNullableObject(
        map['ioTDeviceDetails'],
        IoTDeviceInfoResponse.fromMap,
      ),
      ioTEdgeAgentInfo: pulumi.decodeNullableObject(
        map['ioTEdgeAgentInfo'],
        IoTEdgeAgentInfoResponse.fromMap,
      ),
      ioTEdgeDeviceDetails: pulumi.decodeNullableObject(
        map['ioTEdgeDeviceDetails'],
        IoTDeviceInfoResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      roleStatus: pulumi.decodeOptional(map['roleStatus'], pulumi.decodeString),
      shareMappings: pulumi.decodeOptional(
        map['shareMappings'],
        (value) =>
            pulumi.decodeObjectList(value, MountPointMapResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
