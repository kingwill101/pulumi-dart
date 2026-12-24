// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryRuleForOrganizationRuleDestinationConfigurationMskMonitoringParameters({
  /// Level of enhanced monitoring for the MSK cluster. Valid values: `DEFAULT`, `PER_BROKER`, `PER_TOPIC_PER_BROKER`, `PER_TOPIC_PER_PARTITION`.
  final pulumi.Input<String?>? enhancedMonitoring,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enhancedMonitoring': ?enhancedMonitoring};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enhancedMonitoring: pulumi.decodeOptionalInput(
        map['enhancedMonitoring'],
        pulumi.decodeString,
      ),
    );
  }
}
