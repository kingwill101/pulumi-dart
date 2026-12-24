// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Load balancing settings for a backend pool
class const LoadBalancingSettingsModelResponse({
  /// The additional latency in milliseconds for probes to fall into the lowest latency bucket
  final pulumi.Input<int?>? additionalLatencyMilliseconds,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// Resource status.
  required final pulumi.Input<String> resourceState,

  /// The number of samples to consider for load balancing decisions
  final pulumi.Input<int?>? sampleSize,

  /// The number of samples within the sample period that must succeed
  final pulumi.Input<int?>? successfulSamplesRequired,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLatencyMilliseconds': ?additionalLatencyMilliseconds,
      'id': ?id,
      'name': ?name,
      'resourceState': resourceState,
      'sampleSize': ?sampleSize,
      'successfulSamplesRequired': ?successfulSamplesRequired,
      'type': type,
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
      resourceState: pulumi.decodeInput(
        map['resourceState'],
        pulumi.decodeString,
      ),
      sampleSize: pulumi.decodeOptionalInput(
        map['sampleSize'],
        pulumi.decodeInt,
      ),
      successfulSamplesRequired: pulumi.decodeOptionalInput(
        map['successfulSamplesRequired'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
