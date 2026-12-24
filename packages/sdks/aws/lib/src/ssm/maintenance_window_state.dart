// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MaintenanceWindow resources.
class const MaintenanceWindowState({
  /// Whether targets must be registered with the Maintenance Window before tasks can be defined for those targets.
  final pulumi.Input<bool?>? allowUnassociatedTargets,

  /// The number of hours before the end of the Maintenance Window that Systems Manager stops scheduling new tasks for execution.
  final pulumi.Input<int?>? cutoff,

  /// A description for the maintenance window.
  final pulumi.Input<String?>? description,

  /// The duration of the Maintenance Window in hours.
  final pulumi.Input<int?>? duration,

  /// Whether the maintenance window is enabled. Default: `true`.
  final pulumi.Input<bool?>? enabled,

  /// Timestamp in [ISO-8601 extended format](https://www.iso.org/iso-8601-date-and-time-format.html) when to no longer run the maintenance window.
  final pulumi.Input<String?>? endDate,

  /// The name of the maintenance window.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The schedule of the Maintenance Window in the form of a [cron or rate expression](https://docs.aws.amazon.com/systems-manager/latest/userguide/reference-cron-and-rate-expressions.html).
  final pulumi.Input<String?>? schedule,

  /// The number of days to wait after the date and time specified by a CRON expression before running the maintenance window. Valid range is `1` to `6`.
  final pulumi.Input<int?>? scheduleOffset,

  /// Timezone for schedule in [Internet Assigned Numbers Authority (IANA) Time Zone Database format](https://www.iana.org/time-zones). For example: `America/Los_Angeles`, `etc/UTC`, or `Asia/Seoul`.
  final pulumi.Input<String?>? scheduleTimezone,

  /// Timestamp in [ISO-8601 extended format](https://www.iso.org/iso-8601-date-and-time-format.html) when to begin the maintenance window.
  final pulumi.Input<String?>? startDate,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowUnassociatedTargets': ?allowUnassociatedTargets,
      'cutoff': ?cutoff,
      'description': ?description,
      'duration': ?duration,
      'enabled': ?enabled,
      'endDate': ?endDate,
      'name': ?name,
      'region': ?region,
      'schedule': ?schedule,
      'scheduleOffset': ?scheduleOffset,
      'scheduleTimezone': ?scheduleTimezone,
      'startDate': ?startDate,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowUnassociatedTargets: pulumi.decodeOptionalInput(
        map['allowUnassociatedTargets'],
        pulumi.decodeBool,
      ),
      cutoff: pulumi.decodeOptionalInput(map['cutoff'], pulumi.decodeInt),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(map['duration'], pulumi.decodeInt),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
