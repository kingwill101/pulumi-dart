// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationSetVdmOptionDashboardOption({
  /// Status of your VDM engagement metrics collection.
  required final pulumi.Input<String> engagementMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'engagementMetrics': engagementMetrics};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engagementMetrics: pulumi.decodeInput(
        map['engagementMetrics'],
        pulumi.decodeString,
      ),
    );
  }
}
