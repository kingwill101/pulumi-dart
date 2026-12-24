// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_data_disk_response.dart';
import 'compute_vm_instance_view_status_response.dart';

/// Properties of a virtual machine returned by the Microsoft.Compute API.
class const ComputeVmPropertiesResponse({
  /// Gets data disks blob uri for the virtual machine.
  final pulumi.Input<List<String>?>? dataDiskIds,

  /// Gets all data disks attached to the virtual machine.
  final pulumi.Input<List<ComputeDataDiskResponse>?>? dataDisks,

  /// Gets the network interface ID of the virtual machine.
  final pulumi.Input<String?>? networkInterfaceId,

  /// Gets OS disk blob uri for the virtual machine.
  final pulumi.Input<String?>? osDiskId,

  /// Gets the OS type of the virtual machine.
  final pulumi.Input<String?>? osType,

  /// Gets the statuses of the virtual machine.
  final pulumi.Input<List<ComputeVmInstanceViewStatusResponse>?>? statuses,

  /// Gets the size of the virtual machine.
  final pulumi.Input<String?>? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDiskIds': ?dataDiskIds,
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComputeDataDiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ComputeDataDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaceId': ?networkInterfaceId,
      'osDiskId': ?osDiskId,
      'osType': ?osType,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComputeVmInstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  ComputeVmInstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmSize': ?vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDiskIds: pulumi.decodeOptionalInput(
        map['dataDiskIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) =>
            pulumi.decodeObjectList(value, ComputeDataDiskResponse.fromMap),
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      osDiskId: pulumi.decodeOptionalInput(
        map['osDiskId'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          ComputeVmInstanceViewStatusResponse.fromMap,
        ),
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
