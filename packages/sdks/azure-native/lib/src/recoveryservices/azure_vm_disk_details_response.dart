// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk details for E2A provider.
class const AzureVmDiskDetailsResponse({
  /// The custom target Azure disk name.
  final pulumi.Input<String?>? customTargetDiskName,

  /// The DiskEncryptionSet ARM ID.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk resource id.
  final pulumi.Input<String?>? diskId,

  /// Ordinal\LunId of the disk for the Azure VM.
  final pulumi.Input<String?>? lunId,

  /// Max side in MB.
  final pulumi.Input<String?>? maxSizeMB,

  /// Blob uri of the Azure disk.
  final pulumi.Input<String?>? targetDiskLocation,

  /// The target Azure disk name.
  final pulumi.Input<String?>? targetDiskName,

  /// The VHD id.
  final pulumi.Input<String?>? vhdId,

  /// VHD name.
  final pulumi.Input<String?>? vhdName,

  /// VHD type.
  final pulumi.Input<String?>? vhdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customTargetDiskName': ?customTargetDiskName,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskId': ?diskId,
      'lunId': ?lunId,
      'maxSizeMB': ?maxSizeMB,
      'targetDiskLocation': ?targetDiskLocation,
      'targetDiskName': ?targetDiskName,
      'vhdId': ?vhdId,
      'vhdName': ?vhdName,
      'vhdType': ?vhdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customTargetDiskName: pulumi.decodeOptionalInput(
        map['customTargetDiskName'],
        pulumi.decodeString,
      ),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      lunId: pulumi.decodeOptionalInput(map['lunId'], pulumi.decodeString),
      maxSizeMB: pulumi.decodeOptionalInput(
        map['maxSizeMB'],
        pulumi.decodeString,
      ),
      targetDiskLocation: pulumi.decodeOptionalInput(
        map['targetDiskLocation'],
        pulumi.decodeString,
      ),
      targetDiskName: pulumi.decodeOptionalInput(
        map['targetDiskName'],
        pulumi.decodeString,
      ),
      vhdId: pulumi.decodeOptionalInput(map['vhdId'], pulumi.decodeString),
      vhdName: pulumi.decodeOptionalInput(map['vhdName'], pulumi.decodeString),
      vhdType: pulumi.decodeOptionalInput(map['vhdType'], pulumi.decodeString),
    );
  }
}
