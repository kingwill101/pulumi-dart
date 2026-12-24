// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssm_maintenance_window_maintenance_window_args_doc}
/// The set of arguments for MaintenanceWindow.
/// {@endtemplate}
/// {@macro pulumi_ssm_maintenance_window_maintenance_window_args_doc}
class const MaintenanceWindowArgs({
  /// Whether targets must be registered with the Maintenance Window before tasks can be defined for those targets.
  final pulumi.Input<bool?>? allowUnassociatedTargets,

  /// The number of hours before the end of the Maintenance Window that Systems Manager stops scheduling new tasks for execution.
  required final pulumi.Input<int> cutoff,

  /// A description for the maintenance window.
  final pulumi.Input<String?>? description,

  /// The duration of the Maintenance Window in hours.
  required final pulumi.Input<int> duration,

  /// Whether the maintenance window is enabled. Default: `true`.
  final pulumi.Input<bool?>? enabled,

  /// Timestamp in [ISO-8601 extended format](https://www.iso.org/iso-8601-date-and-time-format.html) when to no longer run the maintenance window.
  final pulumi.Input<String?>? endDate,

  /// The name of the maintenance window.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The schedule of the Maintenance Window in the form of a [cron or rate expression](https://docs.aws.amazon.com/systems-manager/latest/userguide/reference-cron-and-rate-expressions.html).
  required final pulumi.Input<String> schedule,

  /// The number of days to wait after the date and time specified by a CRON expression before running the maintenance window. Valid range is `1` to `6`.
  final pulumi.Input<int?>? scheduleOffset,

  /// Timezone for schedule in [Internet Assigned Numbers Authority (IANA) Time Zone Database format](https://www.iana.org/time-zones). For example: `America/Los_Angeles`, `etc/UTC`, or `Asia/Seoul`.
  final pulumi.Input<String?>? scheduleTimezone,

  /// Timestamp in [ISO-8601 extended format](https://www.iso.org/iso-8601-date-and-time-format.html) when to begin the maintenance window.
  final pulumi.Input<String?>? startDate,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowUnassociatedTargets': ?allowUnassociatedTargets,
      'cutoff': cutoff,
      'description': ?description,
      'duration': duration,
      'enabled': ?enabled,
      'endDate': ?endDate,
      'name': ?name,
      'region': ?region,
      'schedule': schedule,
      'scheduleOffset': ?scheduleOffset,
      'scheduleTimezone': ?scheduleTimezone,
      'startDate': ?startDate,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowUnassociatedTargets: pulumi.decodeOptionalInput(
        map['allowUnassociatedTargets'],
        pulumi.decodeBool,
      ),
      cutoff: pulumi.decodeInput(map['cutoff'], pulumi.decodeInt),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeInt),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      scheduleOffset: pulumi.decodeOptionalInput(
        map['scheduleOffset'],
        pulumi.decodeInt,
      ),
      scheduleTimezone: pulumi.decodeOptionalInput(
        map['scheduleTimezone'],
        pulumi.decodeString,
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
