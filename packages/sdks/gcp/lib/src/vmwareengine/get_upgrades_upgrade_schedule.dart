// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_upgrades_upgrade_schedule_constraints.dart';
import 'get_upgrades_upgrade_schedule_edit_window.dart';
import 'get_upgrades_upgrade_schedule_weekly_window.dart';

class const GetUpgradesUpgradeSchedule({
  /// Constraints applied to the schedule.
  required final pulumi.Input<GetUpgradesUpgradeScheduleConstraints>
  constraints,

  /// The schedule is open for edits during this time interval.
  required final pulumi.Input<List<GetUpgradesUpgradeScheduleEditWindow>>
  editWindows,

  /// Indicates who most recently edited the upgrade schedule. Possible values: `SYSTEM`, `USER`.
  required final pulumi.Input<String> lastEditor,

  /// Start of the edit window (RFC3339).
  required final pulumi.Input<String> startTime,

  /// Weekly time windows for upgrade activities.
  required final pulumi.Input<List<GetUpgradesUpgradeScheduleWeeklyWindow>>
  weeklyWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraints':
          pulumi.Input.mapInputValue<
            GetUpgradesUpgradeScheduleConstraints,
            Map<String, dynamic>
          >(constraints, (value) => value.toMap()),
      'editWindows':
          pulumi.Input.mapInputValue<
            List<GetUpgradesUpgradeScheduleEditWindow>,
            List<Map<String, dynamic>>
          >(
            editWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetUpgradesUpgradeScheduleEditWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastEditor': lastEditor,
      'startTime': startTime,
      'weeklyWindows':
          pulumi.Input.mapInputValue<
            List<GetUpgradesUpgradeScheduleWeeklyWindow>,
            List<Map<String, dynamic>>
          >(
            weeklyWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetUpgradesUpgradeScheduleWeeklyWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraints: pulumi.decodeObjectInput(
        map['constraints'],
        GetUpgradesUpgradeScheduleConstraints.fromMap,
      ),
      editWindows: pulumi.decodeInput(
        map['editWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUpgradesUpgradeScheduleEditWindow.fromMap,
        ),
      ),
      lastEditor: pulumi.decodeInput(map['lastEditor'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      weeklyWindows: pulumi.decodeInput(
        map['weeklyWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUpgradesUpgradeScheduleWeeklyWindow.fromMap,
        ),
      ),
    );
  }
}
