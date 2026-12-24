// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Grouping configuration property bag.
class const GroupingConfigurationResponse({
  /// Grouping enabled
  required final pulumi.Input<bool> enabled,

  /// A list of alert details to group by (when matchingMethod is Selected)
  final pulumi.Input<List<String>?>? groupByAlertDetails,

  /// A list of custom details keys to group by (when matchingMethod is Selected). Only keys defined in the current alert rule may be used.
  final pulumi.Input<List<String>?>? groupByCustomDetails,

  /// A list of entity types to group by (when matchingMethod is Selected). Only entities defined in the current alert rule may be used.
  final pulumi.Input<List<String>?>? groupByEntities,

  /// Limit the group to alerts created within the lookback duration (in ISO 8601 duration format)
  required final pulumi.Input<String> lookbackDuration,

  /// Grouping matching method. When method is Selected at least one of groupByEntities, groupByAlertDetails, groupByCustomDetails must be provided and not empty.
  required final pulumi.Input<String> matchingMethod,

  /// Re-open closed matching incidents
  required final pulumi.Input<bool> reopenClosedIncident,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'groupByAlertDetails': ?groupByAlertDetails,
      'groupByCustomDetails': ?groupByCustomDetails,
      'groupByEntities': ?groupByEntities,
      'lookbackDuration': lookbackDuration,
      'matchingMethod': matchingMethod,
      'reopenClosedIncident': reopenClosedIncident,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      groupByAlertDetails: pulumi.decodeOptionalInput(
        map['groupByAlertDetails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupByCustomDetails: pulumi.decodeOptionalInput(
        map['groupByCustomDetails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupByEntities: pulumi.decodeOptionalInput(
        map['groupByEntities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lookbackDuration: pulumi.decodeInput(
        map['lookbackDuration'],
        pulumi.decodeString,
      ),
      matchingMethod: pulumi.decodeInput(
        map['matchingMethod'],
        pulumi.decodeString,
      ),
      reopenClosedIncident: pulumi.decodeInput(
        map['reopenClosedIncident'],
        pulumi.decodeBool,
      ),
    );
  }
}
