// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_qo_spolicy_details_response.dart';

/// Virtual disk model
class const VirtualDiskResponse({
  /// Gets or sets the disk bus.
  final pulumi.Input<int?>? bus,

  /// Gets or sets the disk bus type.
  final pulumi.Input<String?>? busType,

  /// Gets or sets a value indicating diff disk.
  final pulumi.Input<String?>? createDiffDisk,

  /// Gets or sets the disk id.
  final pulumi.Input<String?>? diskId,

  /// Gets or sets the disk total size.
  final pulumi.Input<int?>? diskSizeGB,

  /// Gets the display name of the virtual disk as shown in the vmmServer. This is the fallback label for a disk when the name is not set.
  required final pulumi.Input<String> displayName,

  /// Gets or sets the disk lun.
  final pulumi.Input<int?>? lun,

  /// Gets or sets the max disk size.
  required final pulumi.Input<int> maxDiskSizeGB,

  /// Gets or sets the name of the disk.
  final pulumi.Input<String?>? name,

  /// The QoS policy for the disk.
  final pulumi.Input<StorageQoSPolicyDetailsResponse?>? storageQoSPolicy,

  /// Gets or sets the disk id in the template.
  final pulumi.Input<String?>? templateDiskId,

  /// Gets the disk vhd format type.
  required final pulumi.Input<String> vhdFormatType,

  /// Gets or sets the disk vhd type.
  final pulumi.Input<String?>? vhdType,

  /// Gets or sets the disk volume type.
  required final pulumi.Input<String> volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bus': ?bus,
      'busType': ?busType,
      'createDiffDisk': ?createDiffDisk,
      'diskId': ?diskId,
      'diskSizeGB': ?diskSizeGB,
      'displayName': displayName,
      'lun': ?lun,
      'maxDiskSizeGB': maxDiskSizeGB,
      'name': ?name,
      'storageQoSPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            StorageQoSPolicyDetailsResponse,
            Map<String, dynamic>
          >(storageQoSPolicy, (value) => value.toMap()),
      'templateDiskId': ?templateDiskId,
      'vhdFormatType': vhdFormatType,
      'vhdType': ?vhdType,
      'volumeType': volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeInt),
      busType: pulumi.decodeOptionalInput(map['busType'], pulumi.decodeString),
      createDiffDisk: pulumi.decodeOptionalInput(
        map['createDiffDisk'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      maxDiskSizeGB: pulumi.decodeInput(map['maxDiskSizeGB'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageQoSPolicy: pulumi.decodeOptionalObjectInput(
        map['storageQoSPolicy'],
        StorageQoSPolicyDetailsResponse.fromMap,
      ),
      templateDiskId: pulumi.decodeOptionalInput(
        map['templateDiskId'],
        pulumi.decodeString,
      ),
      vhdFormatType: pulumi.decodeInput(
        map['vhdFormatType'],
        pulumi.decodeString,
      ),
      vhdType: pulumi.decodeOptionalInput(map['vhdType'], pulumi.decodeString),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
