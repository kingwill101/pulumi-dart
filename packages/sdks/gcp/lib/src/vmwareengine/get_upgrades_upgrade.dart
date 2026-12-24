// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_upgrades_upgrade_component_upgrade.dart';
import 'get_upgrades_upgrade_schedule.dart';

class const GetUpgradesUpgrade({
  /// The list of component upgrades.
  required final pulumi.Input<List<GetUpgradesUpgradeComponentUpgrade>>
  componentUpgrades,

  /// Additional information about the private cloud upgrade.
  required final pulumi.Input<String> description,

  /// End of the edit window (RFC3339).
  required final pulumi.Input<String> endTime,

  /// The estimated total duration of the upgrade in seconds. This information can be used to plan or schedule upgrades to minimize disruptions. Please note that the estimated duration is only an estimate. The actual upgrade duration may vary. A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> estimatedDuration,

  /// The resource name of the specific Upgrade to retrieve. If provided, the 'upgrades' list will contain only this upgrade.
  required final pulumi.Input<String> name,

  /// Schedule details for the upgrade.
  required final pulumi.Input<List<GetUpgradesUpgradeSchedule>> schedules,

  /// The start version of the private cloud for this upgrade.
  required final pulumi.Input<String> startVersion,

  /// Component's upgrade state.
  required final pulumi.Input<String> state,

  /// The targeted version of the private cloud at the end of the upgrade.
  required final pulumi.Input<String> targetVersion,

  /// The type of upgrade. Possible values include: `VSPHERE_UPGRADE`, `VSPHERE_PATCH`, `WORKAROUND`, `FIRMWARE_UPGRADE`, `SWITCH_UPGRADE`, `OTHER`, `INFRASTRUCTURE_UPGRADE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentUpgrades':
          pulumi.Input.mapInputValue<
            List<GetUpgradesUpgradeComponentUpgrade>,
            List<Map<String, dynamic>>
          >(
            componentUpgrades,
            (value) =>
                pulumi.Input.encodeList<
                  GetUpgradesUpgradeComponentUpgrade,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'endTime': endTime,
      'estimatedDuration': estimatedDuration,
      'name': name,
      'schedules':
          pulumi.Input.mapInputValue<
            List<GetUpgradesUpgradeSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetUpgradesUpgradeSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startVersion': startVersion,
      'state': state,
      'targetVersion': targetVersion,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentUpgrades: pulumi.decodeInput(
        map['componentUpgrades'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUpgradesUpgradeComponentUpgrade.fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      estimatedDuration: pulumi.decodeInput(
        map['estimatedDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, GetUpgradesUpgradeSchedule.fromMap),
      ),
      startVersion: pulumi.decodeInput(
        map['startVersion'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      targetVersion: pulumi.decodeInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
