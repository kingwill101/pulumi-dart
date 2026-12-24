// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadRegionDiskTargetEnvironment({
  /// Required. Target project for the disk.
  required final pulumi.Input<String> project,

  /// Required. Target region for the disk.
  required final pulumi.Input<String> region,

  /// Required. Target URLs of the replica zones for the disk.
  required final pulumi.Input<List<String>> replicaZones,

  /// If true, use the BackupDR P4SA credentials for same-project restores. Default is false.
  final pulumi.Input<bool?>? useProjectServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': project,
      'region': region,
      'replicaZones': replicaZones,
      'useProjectServiceAccount': ?useProjectServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      replicaZones: pulumi.decodeInput(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      useProjectServiceAccount: pulumi.decodeOptionalInput(
        map['useProjectServiceAccount'],
        pulumi.decodeBool,
      ),
    );
  }
}
