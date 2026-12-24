// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetVdmOptionsDashboardOptions({
  /// Status of your VDM engagement metrics collection. Valid values: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? engagementMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'engagementMetrics': ?engagementMetrics};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engagementMetrics: pulumi.decodeOptionalInput(
        map['engagementMetrics'],
        pulumi.decodeString,
      ),
    );
  }
}
