// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_resource.dart';
import 'io_tdevice_info.dart';
import 'io_tedge_agent_info.dart';
import 'mount_point_map.dart';

/// {@template pulumi_databoxedge_io_trole_args_doc}
/// The set of arguments for IoTRole.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_io_trole_args_doc}
class const IoTRoleArgs({
  /// Resource allocation
  final pulumi.Input<ComputeResource?>? computeResource,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// Host OS supported by the IoT role.
  required final pulumi.Input<dynamic> hostPlatform,

  /// IoT device metadata to which data box edge device needs to be connected.
  required final pulumi.Input<IoTDeviceInfo> ioTDeviceDetails,

  /// Iot edge agent details to download the agent and bootstrap iot runtime.
  final pulumi.Input<IoTEdgeAgentInfo?>? ioTEdgeAgentInfo,

  /// IoT edge device to which the IoT role needs to be configured.
  required final pulumi.Input<IoTDeviceInfo> ioTEdgeDeviceDetails,

  /// Role type.
  /// Expected value is 'IOT'.
  required final pulumi.Input<String> kind,

  /// The role name.
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Role status.
  required final pulumi.Input<dynamic> roleStatus,

  /// Mount points of shares in role(s).
  final pulumi.Input<List<MountPointMap>?>? shareMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeResource':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeResource,
            Map<String, dynamic>
          >(computeResource, (value) => value.toMap()),
      'deviceName': deviceName,
      'hostPlatform': hostPlatform,
      'ioTDeviceDetails':
          pulumi.Input.mapInputValue<IoTDeviceInfo, Map<String, dynamic>>(
            ioTDeviceDetails,
            (value) => value.toMap(),
          ),
      'ioTEdgeAgentInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IoTEdgeAgentInfo,
            Map<String, dynamic>
          >(ioTEdgeAgentInfo, (value) => value.toMap()),
      'ioTEdgeDeviceDetails':
          pulumi.Input.mapInputValue<IoTDeviceInfo, Map<String, dynamic>>(
            ioTEdgeDeviceDetails,
            (value) => value.toMap(),
          ),
      'kind': kind,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'roleStatus': roleStatus,
      'shareMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<MountPointMap>,
            List<Map<String, dynamic>>
          >(
            shareMappings,
            (value) =>
                pulumi.Input.encodeList<MountPointMap, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeResource: pulumi.decodeOptionalObjectInput(
        map['computeResource'],
        ComputeResource.fromMap,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      hostPlatform: pulumi.decodeInput(map['hostPlatform'], (value) => value),
      ioTDeviceDetails: pulumi.decodeObjectInput(
        map['ioTDeviceDetails'],
        IoTDeviceInfo.fromMap,
      ),
      ioTEdgeAgentInfo: pulumi.decodeOptionalObjectInput(
        map['ioTEdgeAgentInfo'],
        IoTEdgeAgentInfo.fromMap,
      ),
      ioTEdgeDeviceDetails: pulumi.decodeObjectInput(
        map['ioTEdgeDeviceDetails'],
        IoTDeviceInfo.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleStatus: pulumi.decodeInput(map['roleStatus'], (value) => value),
      shareMappings: pulumi.decodeOptionalInput(
        map['shareMappings'],
        (value) => pulumi.decodeObjectList(value, MountPointMap.fromMap),
      ),
    );
  }
}
