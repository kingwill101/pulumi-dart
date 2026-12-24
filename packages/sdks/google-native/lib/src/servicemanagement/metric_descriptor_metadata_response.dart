// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional annotations that can be used to guide the usage of a metric.
class const MetricDescriptorMetadataResponse({
  /// The delay of data points caused by ingestion. Data points older than this age are guaranteed to be ingested and available to be read, excluding data loss due to errors.
  required final pulumi.Input<String> ingestDelay,

  /// Deprecated. Must use the MetricDescriptor.launch_stage instead.
  required final pulumi.Input<String> launchStage,

  /// The sampling period of metric data points. For metrics which are written periodically, consecutive data points are stored at this time interval, excluding data loss due to errors. Metrics with a higher granularity have a smaller sampling period.
  required final pulumi.Input<String> samplePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestDelay': ingestDelay,
      'launchStage': launchStage,
      'samplePeriod': samplePeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestDelay: pulumi.decodeInput(map['ingestDelay'], pulumi.decodeString),
      launchStage: pulumi.decodeInput(map['launchStage'], pulumi.decodeString),
      samplePeriod: pulumi.decodeInput(
        map['samplePeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
