// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceUpgradeHistory({
  /// Optional. Action. Rolloback or Upgrade.
  final pulumi.Input<String?>? action,

  /// Optional. The container image before this instance upgrade.
  final pulumi.Input<String?>? containerImage,

  /// An RFC3339 timestamp in UTC time. This in the format of yyyy-MM-ddTHH:mm:ss.SSSZ.
  /// The milliseconds portion (".SSS") is optional.
  final pulumi.Input<String?>? createTime,

  /// Optional. The framework of this workbench instance.
  final pulumi.Input<String?>? framework,

  /// Optional. The snapshot of the boot disk of this workbench instance before upgrade.
  final pulumi.Input<String?>? snapshot,

  /// (Output)
  /// Output only. The state of this instance upgrade history entry.
  final pulumi.Input<String?>? state,

  /// Optional. Target VM Version, like m63.
  final pulumi.Input<String?>? targetVersion,

  /// Optional. The version of the workbench instance before this upgrade.
  final pulumi.Input<String?>? version,

  /// Optional. The VM image before this instance upgrade.
  final pulumi.Input<String?>? vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'containerImage': ?containerImage,
      'createTime': ?createTime,
      'framework': ?framework,
      'snapshot': ?snapshot,
      'state': ?state,
      'targetVersion': ?targetVersion,
      'version': ?version,
      'vmImage': ?vmImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      framework: pulumi.decodeOptionalInput(
        map['framework'],
        pulumi.decodeString,
      ),
      snapshot: pulumi.decodeOptionalInput(
        map['snapshot'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      targetVersion: pulumi.decodeOptionalInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      vmImage: pulumi.decodeOptionalInput(map['vmImage'], pulumi.decodeString),
    );
  }
}
