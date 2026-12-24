// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume details using the backup policy
class const VolumeBackupsResponse({
  /// Total count of backups for volume
  final pulumi.Input<int?>? backupsCount,

  /// Policy enabled
  final pulumi.Input<bool?>? policyEnabled,

  /// Volume name
  final pulumi.Input<String?>? volumeName,

  /// ResourceId used to identify the Volume
  final pulumi.Input<String?>? volumeResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupsCount': ?backupsCount,
      'policyEnabled': ?policyEnabled,
      'volumeName': ?volumeName,
      'volumeResourceId': ?volumeResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupsCount: pulumi.decodeOptionalInput(
        map['backupsCount'],
        pulumi.decodeInt,
      ),
      policyEnabled: pulumi.decodeOptionalInput(
        map['policyEnabled'],
        pulumi.decodeBool,
      ),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
      volumeResourceId: pulumi.decodeOptionalInput(
        map['volumeResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
