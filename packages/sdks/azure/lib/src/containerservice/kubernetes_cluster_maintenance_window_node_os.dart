// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_maintenance_window_node_os_not_allowed.dart';

class const KubernetesClusterMaintenanceWindowNodeOs({
  /// The day of the month for the maintenance run. Required in combination with AbsoluteMonthly frequency. Value between 0 and 31 (inclusive).
  final pulumi.Input<int?>? dayOfMonth,

  /// The day of the week for the maintenance run. Required in combination with weekly frequency. Possible values are `Friday`, `Monday`, `Saturday`, `Sunday`, `Thursday`, `Tuesday` and `Wednesday`.
  final pulumi.Input<String?>? dayOfWeek,

  /// The duration of the window for maintenance to run in hours. Possible options are between `4` to `24`.
  required final pulumi.Input<int> duration,

  /// Frequency of maintenance. Possible options are `Daily`, `Weekly`, `AbsoluteMonthly` and `RelativeMonthly`.
  required final pulumi.Input<String> frequency,

  /// The interval for maintenance runs. Depending on the frequency this interval is week or month based.
  required final pulumi.Input<int> interval,

  /// One or more `notAllowed` block as defined below.
  final pulumi.Input<List<KubernetesClusterMaintenanceWindowNodeOsNotAllowed>?>?
  notAlloweds,

  /// The date on which the maintenance window begins to take effect.
  final pulumi.Input<String?>? startDate,

  /// The time for maintenance to begin, based on the timezone determined by `utcOffset`. Format is `HH:mm`.
  final pulumi.Input<String?>? startTime,

  /// Used to determine the timezone for cluster maintenance.
  final pulumi.Input<String?>? utcOffset,

  /// The week in the month used for the maintenance run. Options are `First`, `Second`, `Third`, `Fourth`, and `Last`.
  final pulumi.Input<String?>? weekIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': ?dayOfMonth,
      'dayOfWeek': ?dayOfWeek,
      'duration': duration,
      'frequency': frequency,
      'interval': interval,
      'notAlloweds':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterMaintenanceWindowNodeOsNotAllowed>,
            List<Map<String, dynamic>>
          >(
            notAlloweds,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterMaintenanceWindowNodeOsNotAllowed,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startDate': ?startDate,
      'startTime': ?startTime,
      'utcOffset': ?utcOffset,
      'weekIndex': ?weekIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfMonth: pulumi.decodeOptionalInput(
        map['dayOfMonth'],
        pulumi.decodeInt,
      ),
      dayOfWeek: pulumi.decodeOptionalInput(
        map['dayOfWeek'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeInt),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      notAlloweds: pulumi.decodeOptionalInput(
        map['notAlloweds'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterMaintenanceWindowNodeOsNotAllowed.fromMap,
        ),
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      utcOffset: pulumi.decodeOptionalInput(
        map['utcOffset'],
        pulumi.decodeString,
      ),
      weekIndex: pulumi.decodeOptionalInput(
        map['weekIndex'],
        pulumi.decodeString,
      ),
    );
  }
}
