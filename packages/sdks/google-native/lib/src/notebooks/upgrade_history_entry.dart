// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upgrade_history_entry_action.dart';
import 'upgrade_history_entry_state.dart';

/// The entry of VM image upgrade history.
class const UpgradeHistoryEntry({
  /// Action. Rolloback or Upgrade.
  final pulumi.Input<UpgradeHistoryEntryAction?>? action,

  /// The container image before this instance upgrade.
  final pulumi.Input<String?>? containerImage,

  /// The time that this instance upgrade history entry is created.
  final pulumi.Input<String?>? createTime,

  /// The framework of this notebook instance.
  final pulumi.Input<String?>? framework,

  /// The snapshot of the boot disk of this notebook instance before upgrade.
  final pulumi.Input<String?>? snapshot,

  /// The state of this instance upgrade history entry.
  final pulumi.Input<UpgradeHistoryEntryState?>? state,

  /// Target VM Image. Format: `ainotebooks-vm/project/image-name/name`.
  final pulumi.Input<String?>? targetImage,

  /// Target VM Version, like m63.
  final pulumi.Input<String?>? targetVersion,

  /// The version of the notebook instance before this upgrade.
  final pulumi.Input<String?>? version,

  /// The VM image before this instance upgrade.
  final pulumi.Input<String?>? vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeHistoryEntryAction,
            String
          >(action, (value) => value.wireValue),
      'containerImage': ?containerImage,
      'createTime': ?createTime,
      'framework': ?framework,
      'snapshot': ?snapshot,
      'state':
          ?pulumi.Input.mapOptionalInputValue<UpgradeHistoryEntryState, String>(
            state,
            (value) => value.wireValue,
          ),
      'targetImage': ?targetImage,
      'targetVersion': ?targetVersion,
      'version': ?version,
      'vmImage': ?vmImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumOptionalInput(
        map['action'],
        UpgradeHistoryEntryAction.fromValue,
      ),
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
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        UpgradeHistoryEntryState.fromValue,
      ),
      targetImage: pulumi.decodeOptionalInput(
        map['targetImage'],
        pulumi.decodeString,
      ),
      targetVersion: pulumi.decodeOptionalInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      vmImage: pulumi.decodeOptionalInput(map['vmImage'], pulumi.decodeString),
    );
  }
}
