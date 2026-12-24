// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_level_indicator_response.dart';

/// Result data returned by getServiceLevelObjective.
class const GetServiceLevelObjectiveResult({
  /// A calendar period, semantically "since the start of the current ". At this time, only DAY, WEEK, FORTNIGHT, and MONTH are supported.
  final String? calendarPeriod,

  /// Name used for UI elements listing this SLO.
  final String? displayName,

  /// The fraction of service that must be good in order for this objective to be met. 0 &lt; goal &lt;= 0.999.
  final double? goal,

  /// Resource name for this ServiceLevelObjective. The format is: projects/[PROJECT_ID_OR_NUMBER]/services/[SERVICE_ID]/serviceLevelObjectives/[SLO_NAME]
  final String? name,

  /// A rolling time period, semantically "in the past ". Must be an integer multiple of 1 day no larger than 30 days.
  final String? rollingPeriod,

  /// The definition of good service, used to measure and calculate the quality of the Service's performance with respect to a single aspect of service quality.
  final ServiceLevelIndicatorResponse? serviceLevelIndicator,

  /// Labels which have been used to annotate the service-level objective. Label keys must start with a letter. Label keys and values may contain lowercase letters, numbers, underscores, and dashes. Label keys and values have a maximum length of 63 characters, and must be less than 128 bytes in size. Up to 64 label entries may be stored. For labels which do not have a semantic value, the empty string may be supplied for the label value.
  final Map<String, String>? userLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'calendarPeriod': ?calendarPeriod,
      'displayName': ?displayName,
      'goal': ?goal,
      'name': ?name,
      'rollingPeriod': ?rollingPeriod,
      'serviceLevelIndicator': ?serviceLevelIndicator?.toMap(),
      'userLabels': ?userLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      calendarPeriod: pulumi.decodeOptional(
        map['calendarPeriod'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      goal: pulumi.decodeOptional(map['goal'], pulumi.decodeNumber),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rollingPeriod: pulumi.decodeOptional(
        map['rollingPeriod'],
        pulumi.decodeString,
      ),
      serviceLevelIndicator: pulumi.decodeNullableObject(
        map['serviceLevelIndicator'],
        ServiceLevelIndicatorResponse.fromMap,
      ),
      userLabels: pulumi.decodeOptional(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
