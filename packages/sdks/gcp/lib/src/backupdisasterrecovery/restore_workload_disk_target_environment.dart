// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadDiskTargetEnvironment({
  /// Required. Target project for the disk.
  required final pulumi.Input<String> project,

  /// If true, use the BackupDR P4SA credentials for same-project restores. Default is false.
  final pulumi.Input<bool?>? useProjectServiceAccount,

  /// Required. Target zone for the disk.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': project,
      'useProjectServiceAccount': ?useProjectServiceAccount,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      useProjectServiceAccount: pulumi.decodeOptionalInput(
        map['useProjectServiceAccount'],
        pulumi.decodeBool,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
