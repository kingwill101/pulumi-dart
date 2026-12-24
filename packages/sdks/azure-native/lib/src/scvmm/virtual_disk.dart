// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_qo_spolicy_details.dart';

/// Virtual disk model
class const VirtualDisk({
  /// Gets or sets the disk bus.
  final pulumi.Input<int?>? bus,

  /// Gets or sets the disk bus type.
  final pulumi.Input<String?>? busType,

  /// Gets or sets a value indicating diff disk.
  final pulumi.Input<dynamic>? createDiffDisk,

  /// Gets or sets the disk id.
  final pulumi.Input<String?>? diskId,

  /// Gets or sets the disk total size.
  final pulumi.Input<int?>? diskSizeGB,

  /// Gets or sets the disk lun.
  final pulumi.Input<int?>? lun,

  /// Gets or sets the name of the disk.
  final pulumi.Input<String?>? name,

  /// The QoS policy for the disk.
  final pulumi.Input<StorageQoSPolicyDetails?>? storageQoSPolicy,

  /// Gets or sets the disk id in the template.
  final pulumi.Input<String?>? templateDiskId,

  /// Gets or sets the disk vhd type.
  final pulumi.Input<String?>? vhdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bus': ?bus,
      'busType': ?busType,
      'createDiffDisk': ?createDiffDisk,
      'diskId': ?diskId,
      'diskSizeGB': ?diskSizeGB,
      'lun': ?lun,
      'name': ?name,
      'storageQoSPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            StorageQoSPolicyDetails,
            Map<String, dynamic>
          >(storageQoSPolicy, (value) => value.toMap()),
      'templateDiskId': ?templateDiskId,
      'vhdType': ?vhdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeInt),
      busType: pulumi.decodeOptionalInput(map['busType'], pulumi.decodeString),
      createDiffDisk: pulumi.decodeOptionalInput(
        map['createDiffDisk'],
        (value) => value,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageQoSPolicy: pulumi.decodeOptionalObjectInput(
        map['storageQoSPolicy'],
        StorageQoSPolicyDetails.fromMap,
      ),
      templateDiskId: pulumi.decodeOptionalInput(
        map['templateDiskId'],
        pulumi.decodeString,
      ),
      vhdType: pulumi.decodeOptionalInput(map['vhdType'], pulumi.decodeString),
    );
  }
}
