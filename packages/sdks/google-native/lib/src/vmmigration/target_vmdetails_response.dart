// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'applied_license_response_vmmigration_v1alpha1.dart';
import 'compute_scheduling_response_vmmigration_v1alpha1.dart';
import 'network_interface_response_vmmigration_v1alpha1.dart';

/// TargetVMDetails is a collection of details for creating a VM in a target Compute Engine project.
class const TargetVMDetailsResponse({
  /// The OS license returned from the adaptation module report.
  required final pulumi.Input<AppliedLicenseResponseVmmigrationV1alpha1>
  appliedLicense,

  /// The VM Boot Option, as set in the source VM.
  required final pulumi.Input<String> bootOption,

  /// Compute instance scheduling information (if empty default is used).
  required final pulumi.Input<ComputeSchedulingResponseVmmigrationV1alpha1>
  computeScheduling,

  /// The disk type to use in the VM.
  required final pulumi.Input<String> diskType,

  /// The external IP to define in the VM.
  required final pulumi.Input<String> externalIp,

  /// The internal IP to define in the VM. The formats accepted are: `ephemeral` \ ipv4 address \ a named address resource full path.
  required final pulumi.Input<String> internalIp,

  /// A map of labels to associate with the VM.
  required final pulumi.Input<Map<String, String>> labels,

  /// The license type to use in OS adaptation.
  required final pulumi.Input<String> licenseType,

  /// The machine type to create the VM with.
  required final pulumi.Input<String> machineType,

  /// The machine type series to create the VM with.
  required final pulumi.Input<String> machineTypeSeries,

  /// The metadata key/value pairs to assign to the VM.
  required final pulumi.Input<Map<String, String>> metadata,

  /// The name of the VM to create.
  required final pulumi.Input<String> name,

  /// The network to connect the VM to.
  required final pulumi.Input<String> network,

  /// List of NICs connected to this VM.
  required final pulumi.Input<List<NetworkInterfaceResponseVmmigrationV1alpha1>>
  networkInterfaces,

  /// A list of network tags to associate with the VM.
  required final pulumi.Input<List<String>> networkTags,

  /// The project in which to create the VM.
  required final pulumi.Input<String> project,

  /// Defines whether the instance has Secure Boot enabled. This can be set to true only if the vm boot option is EFI.
  required final pulumi.Input<bool> secureBoot,

  /// The service account to associate the VM with.
  required final pulumi.Input<String> serviceAccount,

  /// The subnetwork to connect the VM to.
  required final pulumi.Input<String> subnetwork,

  /// The full path of the resource of type TargetProject which represents the Compute Engine project in which to create this VM.
  required final pulumi.Input<String> targetProject,

  /// The zone in which to create the VM.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedLicense':
          pulumi.Input.mapInputValue<
            AppliedLicenseResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(appliedLicense, (value) => value.toMap()),
      'bootOption': bootOption,
      'computeScheduling':
          pulumi.Input.mapInputValue<
            ComputeSchedulingResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(computeScheduling, (value) => value.toMap()),
      'diskType': diskType,
      'externalIp': externalIp,
      'internalIp': internalIp,
      'labels': labels,
      'licenseType': licenseType,
      'machineType': machineType,
      'machineTypeSeries': machineTypeSeries,
      'metadata': metadata,
      'name': name,
      'network': network,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponseVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkTags': networkTags,
      'project': project,
      'secureBoot': secureBoot,
      'serviceAccount': serviceAccount,
      'subnetwork': subnetwork,
      'targetProject': targetProject,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedLicense: pulumi.decodeObjectInput(
        map['appliedLicense'],
        AppliedLicenseResponseVmmigrationV1alpha1.fromMap,
      ),
      bootOption: pulumi.decodeInput(map['bootOption'], pulumi.decodeString),
      computeScheduling: pulumi.decodeObjectInput(
        map['computeScheduling'],
        ComputeSchedulingResponseVmmigrationV1alpha1.fromMap,
      ),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      externalIp: pulumi.decodeInput(map['externalIp'], pulumi.decodeString),
      internalIp: pulumi.decodeInput(map['internalIp'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      machineTypeSeries: pulumi.decodeInput(
        map['machineTypeSeries'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      networkTags: pulumi.decodeInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      secureBoot: pulumi.decodeInput(map['secureBoot'], pulumi.decodeBool),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      targetProject: pulumi.decodeInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
