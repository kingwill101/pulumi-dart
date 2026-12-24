// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricDescriptorMetadata({
  /// The delay of data points caused by ingestion. Data points older than this age are guaranteed to be ingested and available to be read, excluding data loss due to errors. In `[duration format](https://developers.google.com/protocol-buffers/docs/reference/google.protobuf?&_ga=2.264881487.1507873253.1593446723-935052455.1591817775#google.protobuf.Duration)`.
  final pulumi.Input<String?>? ingestDelay,

  /// The sampling period of metric data points. For metrics which are written periodically, consecutive data points are stored at this time interval, excluding data loss due to errors. Metrics with a higher granularity have a smaller sampling period. In `[duration format](https://developers.google.com/protocol-buffers/docs/reference/google.protobuf?&_ga=2.264881487.1507873253.1593446723-935052455.1591817775#google.protobuf.Duration)`.
  final pulumi.Input<String?>? samplePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestDelay': ?ingestDelay,
      'samplePeriod': ?samplePeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestDelay: pulumi.decodeOptionalInput(
        map['ingestDelay'],
        pulumi.decodeString,
      ),
      samplePeriod: pulumi.decodeOptionalInput(
        map['samplePeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
