// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_scheduled_incident_grouping.dart';

class const AlertRuleScheduledIncident({
  /// Whether to create an incident from alerts triggered by this Sentinel Scheduled Alert Rule?
  required final pulumi.Input<bool> createIncidentEnabled,

  /// A `grouping` block as defined below.
  required final pulumi.Input<AlertRuleScheduledIncidentGrouping> grouping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIncidentEnabled': createIncidentEnabled,
      'grouping':
          pulumi.Input.mapInputValue<
            AlertRuleScheduledIncidentGrouping,
            Map<String, dynamic>
          >(grouping, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createIncidentEnabled: pulumi.decodeInput(
        map['createIncidentEnabled'],
        pulumi.decodeBool,
      ),
      grouping: pulumi.decodeObjectInput(
        map['grouping'],
        AlertRuleScheduledIncidentGrouping.fromMap,
      ),
    );
  }
}
