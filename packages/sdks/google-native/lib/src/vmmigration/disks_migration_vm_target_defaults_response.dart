// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'boot_disk_defaults_response.dart';
import 'compute_scheduling_response.dart';
import 'encryption_response.dart';
import 'network_interface_response.dart';

/// Details for creation of a VM that migrated data disks will be attached to.
class const DisksMigrationVmTargetDefaultsResponse({
  /// Optional. Additional licenses to assign to the VM.
  required final pulumi.Input<List<String>> additionalLicenses,

  /// Optional. Details of the boot disk of the VM.
  required final pulumi.Input<BootDiskDefaultsResponse> bootDiskDefaults,

  /// Optional. Compute instance scheduling information (if empty default is used).
  required final pulumi.Input<ComputeSchedulingResponse> computeScheduling,

  /// Optional. The encryption to apply to the VM.
  required final pulumi.Input<EncryptionResponse> encryption,

  /// Optional. The hostname to assign to the VM.
  required final pulumi.Input<String> hostname,

  /// Optional. A map of labels to associate with the VM.
  required final pulumi.Input<Map<String, String>> labels,

  /// The machine type to create the VM with.
  required final pulumi.Input<String> machineType,

  /// Optional. The machine type series to create the VM with. For presentation only.
  required final pulumi.Input<String> machineTypeSeries,

  /// Optional. The metadata key/value pairs to assign to the VM.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Optional. NICs to attach to the VM.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// Optional. A list of network tags to associate with the VM.
  required final pulumi.Input<List<String>> networkTags,

  /// Optional. Defines whether the instance has Secure Boot enabled. This can be set to true only if the VM boot option is EFI.
  required final pulumi.Input<bool> secureBoot,

  /// Optional. The service account to associate the VM with.
  required final pulumi.Input<String> serviceAccount,

  /// The name of the VM to create.
  required final pulumi.Input<String> vmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLicenses': additionalLicenses,
      'bootDiskDefaults':
          pulumi.Input.mapInputValue<
            BootDiskDefaultsResponse,
            Map<String, dynamic>
          >(bootDiskDefaults, (value) => value.toMap()),
      'computeScheduling':
          pulumi.Input.mapInputValue<
            ComputeSchedulingResponse,
            Map<String, dynamic>
          >(computeScheduling, (value) => value.toMap()),
      'encryption':
          pulumi.Input.mapInputValue<EncryptionResponse, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'hostname': hostname,
      'labels': labels,
      'machineType': machineType,
      'machineTypeSeries': machineTypeSeries,
      'metadata': metadata,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkTags': networkTags,
      'secureBoot': secureBoot,
      'serviceAccount': serviceAccount,
      'vmName': vmName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLicenses: pulumi.decodeInput(
        map['additionalLicenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bootDiskDefaults: pulumi.decodeObjectInput(
        map['bootDiskDefaults'],
        BootDiskDefaultsResponse.fromMap,
      ),
      computeScheduling: pulumi.decodeObjectInput(
        map['computeScheduling'],
        ComputeSchedulingResponse.fromMap,
      ),
      encryption: pulumi.decodeObjectInput(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      machineTypeSeries: pulumi.decodeInput(
        map['machineTypeSeries'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      networkTags: pulumi.decodeInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secureBoot: pulumi.decodeInput(map['secureBoot'], pulumi.decodeBool),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
    );
  }
}
