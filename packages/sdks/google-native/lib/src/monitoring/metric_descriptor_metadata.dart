// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_descriptor_metadata_launch_stage.dart';

/// Additional annotations that can be used to guide the usage of a metric.
class const MetricDescriptorMetadata({
  /// The delay of data points caused by ingestion. Data points older than this age are guaranteed to be ingested and available to be read, excluding data loss due to errors.
  final pulumi.Input<String?>? ingestDelay,

  /// Deprecated. Must use the MetricDescriptor.launch_stage instead.
  final pulumi.Input<MetricDescriptorMetadataLaunchStage?>? launchStage,

  /// The sampling period of metric data points. For metrics which are written periodically, consecutive data points are stored at this time interval, excluding data loss due to errors. Metrics with a higher granularity have a smaller sampling period.
  final pulumi.Input<String?>? samplePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestDelay': ?ingestDelay,
      'launchStage':
          ?pulumi.Input.mapOptionalInputValue<
            MetricDescriptorMetadataLaunchStage,
            String
          >(launchStage, (value) => value.wireValue),
      'samplePeriod': ?samplePeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestDelay: pulumi.decodeOptionalInput(
        map['ingestDelay'],
        pulumi.decodeString,
      ),
      launchStage: pulumi.decodeEnumOptionalInput(
        map['launchStage'],
        MetricDescriptorMetadataLaunchStage.fromValue,
      ),
      samplePeriod: pulumi.decodeOptionalInput(
        map['samplePeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
