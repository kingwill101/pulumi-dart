// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBackendPoolLoadBalancing({
  /// The additional latency in milliseconds for probes to fall into the lowest latency bucket. Defaults to `0`.
  final pulumi.Input<int?>? additionalLatencyMilliseconds,

  /// The ID of the FrontDoor.
  final pulumi.Input<String?>? id,

  /// Specifies the name of the Load Balancer.
  required final pulumi.Input<String> name,

  /// The number of samples to consider for load balancing decisions. Defaults to `4`.
  final pulumi.Input<int?>? sampleSize,

  /// The number of samples within the sample period that must succeed. Defaults to `2`.
  final pulumi.Input<int?>? successfulSamplesRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLatencyMilliseconds': ?additionalLatencyMilliseconds,
      'id': ?id,
      'name': name,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
