// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionStoppingCondition({
  /// Maximum runtime allowed in seconds.
  final pulumi.Input<int?>? maxRuntimeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxRuntimeInSeconds': ?maxRuntimeInSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRuntimeInSeconds: pulumi.decodeOptionalInput(
        map['maxRuntimeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
