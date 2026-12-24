// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Pipeline ElapsedTime Metric Policy.
class const PipelineElapsedTimeMetricPolicyResponse({
  /// TimeSpan value, after which an Azure Monitoring Metric is fired.
  final pulumi.Input<dynamic>? duration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': ?duration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(map['duration'], (value) => value),
    );
  }
}
