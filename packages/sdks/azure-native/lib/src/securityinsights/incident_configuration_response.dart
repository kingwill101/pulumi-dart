// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grouping_configuration_response.dart';

/// Incident Configuration property bag.
class const IncidentConfigurationResponse({
  /// Create incidents from alerts triggered by this analytics rule
  required final pulumi.Input<bool> createIncident,

  /// Set how the alerts that are triggered by this analytics rule, are grouped into incidents
  final pulumi.Input<GroupingConfigurationResponse?>? groupingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIncident': createIncident,
      'groupingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupingConfigurationResponse,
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
        GroupingConfigurationResponse.fromMap,
      ),
    );
  }
}
