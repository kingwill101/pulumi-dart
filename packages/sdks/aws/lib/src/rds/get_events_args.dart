// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_get_events_get_events_args_doc}
/// Arguments for getEvents.
/// {@endtemplate}
/// {@macro pulumi_rds_get_events_get_events_args_doc}
class const GetEventsArgs({
  /// Number of minutes to look back from now. Conflicts with `startTime` and `endTime`.
  final pulumi.Input<int?>? duration,

  /// End of the time interval, in RFC3339 format. Conflicts with `duration`.
  final pulumi.Input<String?>? endTime,

  /// Set of event categories to filter on, e.g. `failure`, `maintenance`, `configuration change`. Defaults to all categories.
  final pulumi.Input<List<String>?>? eventCategories,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the source, such as a DB instance or DB cluster identifier. Requires `sourceType` to also be set.
  final pulumi.Input<String?>? sourceIdentifier,

  /// Type of source. Valid values include `db-instance`, `db-cluster`, `db-snapshot`, `db-parameter-group`, `db-security-group`, `db-cluster-snapshot`, `custom-engine-version`, `db-proxy`, `blue-green-deployment`, `db-shard-group`, and `zero-etl`.
  final pulumi.Input<String?>? sourceType,

  /// Start of the time interval, in RFC3339 format. Conflicts with `duration`.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'endTime': ?endTime,
      'eventCategories': ?eventCategories,
      'region': ?region,
      'sourceIdentifier': ?sourceIdentifier,
      'sourceType': ?sourceType,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(map['duration'], pulumi.decodeInt),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      eventCategories: pulumi.decodeOptionalInput(
        map['eventCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceIdentifier: pulumi.decodeOptionalInput(
        map['sourceIdentifier'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
