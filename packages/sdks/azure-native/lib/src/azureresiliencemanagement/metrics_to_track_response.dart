// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metrics object
class const MetricsToTrackResponse({
  /// Destination AMW account where the time-series data of the metric lives.
  required final pulumi.Input<String> destinationAmwAccountUrl,

  /// Full url of the metric.
  required final pulumi.Input<String> metricId,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAmwAccountUrl': destinationAmwAccountUrl,
      'metricId': metricId,
      'metricName': metricName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAmwAccountUrl: pulumi.decodeInput(
        map['destinationAmwAccountUrl'],
        pulumi.decodeString,
      ),
      metricId: pulumi.decodeInput(map['metricId'], pulumi.decodeString),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
    );
  }
}
