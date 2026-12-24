// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_engine_target_defaults_disk_type.dart';
import 'compute_engine_target_defaults_license_type.dart';
import 'compute_scheduling.dart';
import 'encryption.dart';
import 'network_interface.dart';

/// ComputeEngineTargetDefaults is a collection of details for creating a VM in a target Compute Engine project.
class const ComputeEngineTargetDefaults({
  /// Additional licenses to assign to the VM.
  final pulumi.Input<List<String>?>? additionalLicenses,

  /// Compute instance scheduling information (if empty default is used).
  final pulumi.Input<ComputeScheduling?>? computeScheduling,

  /// The disk type to use in the VM.
  final pulumi.Input<ComputeEngineTargetDefaultsDiskType?>? diskType,

  /// Optional. Immutable. The encryption to apply to the VM disks.
  final pulumi.Input<Encryption?>? encryption,

  /// The hostname to assign to the VM.
  final pulumi.Input<String?>? hostname,

  /// A map of labels to associate with the VM.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The license type to use in OS adaptation.
  final pulumi.Input<ComputeEngineTargetDefaultsLicenseType?>? licenseType,

  /// The machine type to create the VM with.
  final pulumi.Input<String?>? machineType,

  /// The machine type series to create the VM with.
  final pulumi.Input<String?>? machineTypeSeries,

  /// The metadata key/value pairs to assign to the VM.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// List of NICs connected to this VM.
  final pulumi.Input<List<NetworkInterface>?>? networkInterfaces,

  /// A list of network tags to associate with the VM.
  final pulumi.Input<List<String>?>? networkTags,

  /// Defines whether the instance has Secure Boot enabled. This can be set to true only if the VM boot option is EFI.
  final pulumi.Input<bool?>? secureBoot,

  /// The service account to associate the VM with.
  final pulumi.Input<String?>? serviceAccount,

  /// The full path of the resource of type TargetProject which represents the Compute Engine project in which to create this VM.
  final pulumi.Input<String?>? targetProject,

  /// The name of the VM to create.
  final pulumi.Input<String?>? vmName,

  /// The zone in which to create the VM.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLicenses': ?additionalLicenses,
      'computeScheduling':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeScheduling,
            Map<String, dynamic>
          >(computeScheduling, (value) => value.toMap()),
      'diskType':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeEngineTargetDefaultsDiskType,
            String
          >(diskType, (value) => value.wireValue),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'hostname': ?hostname,
      'labels': ?labels,
      'licenseType':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeEngineTargetDefaultsLicenseType,
            String
          >(licenseType, (value) => value.wireValue),
      'machineType': ?machineType,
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
      'targetProject': ?targetProject,
      'vmName': ?vmName,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLicenses: pulumi.decodeOptionalInput(
        map['additionalLicenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      computeScheduling: pulumi.decodeOptionalObjectInput(
        map['computeScheduling'],
        ComputeScheduling.fromMap,
      ),
      diskType: pulumi.decodeEnumOptionalInput(
        map['diskType'],
        ComputeEngineTargetDefaultsDiskType.fromValue,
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
      licenseType: pulumi.decodeEnumOptionalInput(
        map['licenseType'],
        ComputeEngineTargetDefaultsLicenseType.fromValue,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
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
      targetProject: pulumi.decodeOptionalInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
      vmName: pulumi.decodeOptionalInput(map['vmName'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
