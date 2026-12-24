// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grouping_configuration.dart';

/// Incident Configuration property bag.
class const IncidentConfiguration({
  /// Create incidents from alerts triggered by this analytics rule
  required final pulumi.Input<bool> createIncident,

  /// Set how the alerts that are triggered by this analytics rule, are grouped into incidents
  final pulumi.Input<GroupingConfiguration?>? groupingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIncident': createIncident,
      'groupingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupingConfiguration,
            Map<String, dynamic>
          >(groupingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createIncident: pulumi.decodeInput(
        map['createIncident'],
        pulumi.decodeBool,
      ),
      groupingConfiguration: pulumi.decodeOptionalObjectInput(
        map['groupingConfiguration'],
        GroupingConfiguration.fromMap,
      ),
    );
  }
}
