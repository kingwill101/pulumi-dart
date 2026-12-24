// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The entry of VM image upgrade history.
class const UpgradeHistoryEntryResponseNotebooksV2({
  /// Optional. Action. Rolloback or Upgrade.
  required final pulumi.Input<String> action,

  /// Optional. The container image before this instance upgrade.
  required final pulumi.Input<String> containerImage,

  /// Immutable. The time that this instance upgrade history entry is created.
  required final pulumi.Input<String> createTime,

  /// Optional. The framework of this notebook instance.
  required final pulumi.Input<String> framework,

  /// Optional. The snapshot of the boot disk of this notebook instance before upgrade.
  required final pulumi.Input<String> snapshot,

  /// The state of this instance upgrade history entry.
  required final pulumi.Input<String> state,

  /// Optional. Target VM Version, like m63.
  required final pulumi.Input<String> targetVersion,

  /// Optional. The version of the notebook instance before this upgrade.
  required final pulumi.Input<String> version,

  /// Optional. The VM image before this instance upgrade.
  required final pulumi.Input<String> vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'containerImage': containerImage,
      'createTime': createTime,
      'framework': framework,
      'snapshot': snapshot,
      'state': state,
      'targetVersion': targetVersion,
      'version': version,
      'vmImage': vmImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      containerImage: pulumi.decodeInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      framework: pulumi.decodeInput(map['framework'], pulumi.decodeString),
      snapshot: pulumi.decodeInput(map['snapshot'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      targetVersion: pulumi.decodeInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      vmImage: pulumi.decodeInput(map['vmImage'], pulumi.decodeString),
    );
  }
}
