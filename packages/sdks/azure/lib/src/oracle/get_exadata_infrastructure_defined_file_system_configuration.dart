// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExadataInfrastructureDefinedFileSystemConfiguration({
  /// Whether the backup partition is enabled.
  required final pulumi.Input<bool> backupPartitionEnabled,

  /// The minimum size of the file system in GB.
  required final pulumi.Input<int> minimumSizeInGb,

  /// Mount path for the file system.
  required final pulumi.Input<String> mountPoint,

  /// Whether the resizable is enabled.
  required final pulumi.Input<bool> resizableEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPartitionEnabled': backupPartitionEnabled,
      'minimumSizeInGb': minimumSizeInGb,
      'mountPoint': mountPoint,
      'resizableEnabled': resizableEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPartitionEnabled: pulumi.decodeInput(
        map['backupPartitionEnabled'],
        pulumi.decodeBool,
      ),
      minimumSizeInGb: pulumi.decodeInput(
        map['minimumSizeInGb'],
        pulumi.decodeInt,
      ),
      mountPoint: pulumi.decodeInput(map['mountPoint'], pulumi.decodeString),
      resizableEnabled: pulumi.decodeInput(
        map['resizableEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
