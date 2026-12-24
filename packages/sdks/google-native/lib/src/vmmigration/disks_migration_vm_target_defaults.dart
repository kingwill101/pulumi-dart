// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'boot_disk_defaults.dart';
import 'compute_scheduling.dart';
import 'encryption.dart';
import 'network_interface.dart';

/// Details for creation of a VM that migrated data disks will be attached to.
class const DisksMigrationVmTargetDefaults({
  /// Optional. Additional licenses to assign to the VM.
  final pulumi.Input<List<String>?>? additionalLicenses,

  /// Optional. Details of the boot disk of the VM.
  final pulumi.Input<BootDiskDefaults?>? bootDiskDefaults,

  /// Optional. Compute instance scheduling information (if empty default is used).
  final pulumi.Input<ComputeScheduling?>? computeScheduling,

  /// Optional. The encryption to apply to the VM.
  final pulumi.Input<Encryption?>? encryption,

  /// Optional. The hostname to assign to the VM.
  final pulumi.Input<String?>? hostname,

  /// Optional. A map of labels to associate with the VM.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The machine type to create the VM with.
  required final pulumi.Input<String> machineType,

  /// Optional. The machine type series to create the VM with. For presentation only.
  final pulumi.Input<String?>? machineTypeSeries,

  /// Optional. The metadata key/value pairs to assign to the VM.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Optional. NICs to attach to the VM.
  final pulumi.Input<List<NetworkInterface>?>? networkInterfaces,

  /// Optional. A list of network tags to associate with the VM.
  final pulumi.Input<List<String>?>? networkTags,

  /// Optional. Defines whether the instance has Secure Boot enabled. This can be set to true only if the VM boot option is EFI.
  final pulumi.Input<bool?>? secureBoot,

  /// Optional. The service account to associate the VM with.
  final pulumi.Input<String?>? serviceAccount,

  /// The name of the VM to create.
  required final pulumi.Input<String> vmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLicenses': ?additionalLicenses,
      'bootDiskDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            BootDiskDefaults,
            Map<String, dynamic>
          >(bootDiskDefaults, (value) => value.toMap()),
      'computeScheduling':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeScheduling,
            Map<String, dynamic>
          >(computeScheduling, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'hostname': ?hostname,
      'labels': ?labels,
      'machineType': machineType,
      'machineTypeSeries': ?machineTypeSeries,
      'metadata': ?metadata,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<NetworkInterface, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'networkTags': ?networkTags,
      'secureBoot': ?secureBoot,
      'serviceAccount': ?serviceAccount,
      'vmName': vmName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLicenses: pulumi.decodeOptionalInput(
        map['additionalLicenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bootDiskDefaults: pulumi.decodeOptionalObjectInput(
        map['bootDiskDefaults'],
        BootDiskDefaults.fromMap,
      ),
      computeScheduling: pulumi.decodeOptionalObjectInput(
        map['computeScheduling'],
        ComputeScheduling.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      machineTypeSeries: pulumi.decodeOptionalInput(
        map['machineTypeSeries'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(value, NetworkInterface.fromMap),
      ),
      networkTags: pulumi.decodeOptionalInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secureBoot: pulumi.decodeOptionalInput(
        map['secureBoot'],
        pulumi.decodeBool,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
    );
  }
}
