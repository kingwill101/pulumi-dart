// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_scheduling_vmmigration_v1alpha1.dart';
import 'network_interface_vmmigration_v1alpha1.dart';
import 'target_vmdetails_disk_type.dart';
import 'target_vmdetails_license_type.dart';

/// TargetVMDetails is a collection of details for creating a VM in a target Compute Engine project.
class const TargetVMDetails({
  /// Compute instance scheduling information (if empty default is used).
  final pulumi.Input<ComputeSchedulingVmmigrationV1alpha1?>? computeScheduling,

  /// The disk type to use in the VM.
  final pulumi.Input<TargetVMDetailsDiskType?>? diskType,

  /// The external IP to define in the VM.
  final pulumi.Input<String?>? externalIp,

  /// The internal IP to define in the VM. The formats accepted are: `ephemeral` \ ipv4 address \ a named address resource full path.
  final pulumi.Input<String?>? internalIp,

  /// A map of labels to associate with the VM.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The license type to use in OS adaptation.
  final pulumi.Input<TargetVMDetailsLicenseType?>? licenseType,

  /// The machine type to create the VM with.
  final pulumi.Input<String?>? machineType,

  /// The machine type series to create the VM with.
  final pulumi.Input<String?>? machineTypeSeries,

  /// The metadata key/value pairs to assign to the VM.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the VM to create.
  final pulumi.Input<String?>? name,

  /// The network to connect the VM to.
  final pulumi.Input<String?>? network,

  /// List of NICs connected to this VM.
  final pulumi.Input<List<NetworkInterfaceVmmigrationV1alpha1>?>?
  networkInterfaces,

  /// A list of network tags to associate with the VM.
  final pulumi.Input<List<String>?>? networkTags,

  /// Defines whether the instance has Secure Boot enabled. This can be set to true only if the vm boot option is EFI.
  final pulumi.Input<bool?>? secureBoot,

  /// The service account to associate the VM with.
  final pulumi.Input<String?>? serviceAccount,

  /// The subnetwork to connect the VM to.
  final pulumi.Input<String?>? subnetwork,

  /// The full path of the resource of type TargetProject which represents the Compute Engine project in which to create this VM.
  final pulumi.Input<String?>? targetProject,

  /// The zone in which to create the VM.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeScheduling':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeSchedulingVmmigrationV1alpha1,
            Map<String, dynamic>
          >(computeScheduling, (value) => value.toMap()),
      'diskType':
          ?pulumi.Input.mapOptionalInputValue<TargetVMDetailsDiskType, String>(
            diskType,
            (value) => value.wireValue,
          ),
      'externalIp': ?externalIp,
      'internalIp': ?internalIp,
      'labels': ?labels,
      'licenseType':
          ?pulumi.Input.mapOptionalInputValue<
            TargetVMDetailsLicenseType,
            String
          >(licenseType, (value) => value.wireValue),
      'machineType': ?machineType,
      'machineTypeSeries': ?machineTypeSeries,
      'metadata': ?metadata,
      'name': ?name,
      'network': ?network,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkTags': ?networkTags,
      'secureBoot': ?secureBoot,
      'serviceAccount': ?serviceAccount,
      'subnetwork': ?subnetwork,
      'targetProject': ?targetProject,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeScheduling: pulumi.decodeOptionalObjectInput(
        map['computeScheduling'],
        ComputeSchedulingVmmigrationV1alpha1.fromMap,
      ),
      diskType: pulumi.decodeEnumOptionalInput(
        map['diskType'],
        TargetVMDetailsDiskType.fromValue,
      ),
      externalIp: pulumi.decodeOptionalInput(
        map['externalIp'],
        pulumi.decodeString,
      ),
      internalIp: pulumi.decodeOptionalInput(
        map['internalIp'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      licenseType: pulumi.decodeEnumOptionalInput(
        map['licenseType'],
        TargetVMDetailsLicenseType.fromValue,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceVmmigrationV1alpha1.fromMap,
        ),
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
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      targetProject: pulumi.decodeOptionalInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
