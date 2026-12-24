// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_nrt_incident_grouping.dart';

class const AlertRuleNrtIncident({
  /// Whether to create an incident from alerts triggered by this Sentinel NRT Alert Rule?
  required final pulumi.Input<bool> createIncidentEnabled,

  /// A `grouping` block as defined below.
  required final pulumi.Input<AlertRuleNrtIncidentGrouping> grouping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIncidentEnabled': createIncidentEnabled,
      'grouping':
          pulumi.Input.mapInputValue<
            AlertRuleNrtIncidentGrouping,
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
        AlertRuleNrtIncidentGrouping.fromMap,
      ),
    );
  }
}
