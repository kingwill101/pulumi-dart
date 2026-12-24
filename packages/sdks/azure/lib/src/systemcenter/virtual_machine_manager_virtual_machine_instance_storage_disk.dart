// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineManagerVirtualMachineInstanceStorageDisk({
  /// The disk bus. Possible values are between `0` and `3`.
  final pulumi.Input<int?>? bus,

  /// The disk bus type. Possible values are `IDE` and `SCSI`.
  final pulumi.Input<String?>? busType,

  /// The disk total size.
  final pulumi.Input<int?>? diskSizeGb,

  /// The disk lun. Possible values are between `0` and `63`.
  final pulumi.Input<int?>? lun,

  /// The name of the disk.
  final pulumi.Input<String?>? name,

  /// The name of the Storage QoS policy.
  final pulumi.Input<String?>? storageQosPolicyName,

  /// The disk ID in the System Center Virtual Machine Manager Virtual Machine Template. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? templateDiskId,

  /// The disk vhd type. Possible values are `Dynamic` and `Fixed`.
  final pulumi.Input<String?>? vhdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bus': ?bus,
      'busType': ?busType,
      'diskSizeGb': ?diskSizeGb,
      'lun': ?lun,
      'name': ?name,
      'storageQosPolicyName': ?storageQosPolicyName,
      'templateDiskId': ?templateDiskId,
      'vhdType': ?vhdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeInt),
      busType: pulumi.decodeOptionalInput(map['busType'], pulumi.decodeString),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageQosPolicyName: pulumi.decodeOptionalInput(
        map['storageQosPolicyName'],
        pulumi.decodeString,
      ),
      templateDiskId: pulumi.decodeOptionalInput(
        map['templateDiskId'],
        pulumi.decodeString,
      ),
      vhdType: pulumi.decodeOptionalInput(map['vhdType'], pulumi.decodeString),
    );
  }
}
