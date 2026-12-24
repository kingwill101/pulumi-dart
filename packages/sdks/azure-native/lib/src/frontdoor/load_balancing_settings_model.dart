// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Load balancing settings for a backend pool
class const LoadBalancingSettingsModel({
  /// The additional latency in milliseconds for probes to fall into the lowest latency bucket
  final pulumi.Input<int?>? additionalLatencyMilliseconds,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// The number of samples to consider for load balancing decisions
  final pulumi.Input<int?>? sampleSize,

  /// The number of samples within the sample period that must succeed
  final pulumi.Input<int?>? successfulSamplesRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLatencyMilliseconds': ?additionalLatencyMilliseconds,
      'id': ?id,
      'name': ?name,
      'sampleSize': ?sampleSize,
      'successfulSamplesRequired': ?successfulSamplesRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLatencyMilliseconds: pulumi.decodeOptionalInput(
        map['additionalLatencyMilliseconds'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
