// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Round-Robin load balancing settings for a backend pool
class const LoadBalancingSettingsParametersResponse({
  /// The additional latency in milliseconds for probes to fall into the lowest latency bucket
  final pulumi.Input<int?>? additionalLatencyInMilliseconds,

  /// The number of samples to consider for load balancing decisions
  final pulumi.Input<int?>? sampleSize,

  /// The number of samples within the sample period that must succeed
  final pulumi.Input<int?>? successfulSamplesRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLatencyInMilliseconds': ?additionalLatencyInMilliseconds,
      'sampleSize': ?sampleSize,
      'successfulSamplesRequired': ?successfulSamplesRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLatencyInMilliseconds: pulumi.decodeOptionalInput(
        map['additionalLatencyInMilliseconds'],
        pulumi.decodeInt,
      ),
      sampleSize: pulumi.decodeOptionalInput(
        map['sampleSize'],
        pulumi.decodeInt,
      ),
      successfulSamplesRequired: pulumi.decodeOptionalInput(
        map['successfulSamplesRequired'],
        pulumi.decodeInt,
      ),
    );
  }
}
