// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorOriginGroupLoadBalancing({
  /// Specifies the additional latency in milliseconds for probes to fall into the lowest latency bucket.
  required final pulumi.Input<int> additionalLatencyInMilliseconds,

  /// Specifies the number of samples to consider for load balancing decisions.
  required final pulumi.Input<int> sampleSize,

  /// Specifies the number of samples within the sample period that must succeed.
  required final pulumi.Input<int> successfulSamplesRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLatencyInMilliseconds': additionalLatencyInMilliseconds,
      'sampleSize': sampleSize,
      'successfulSamplesRequired': successfulSamplesRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLatencyInMilliseconds: pulumi.decodeInput(
        map['additionalLatencyInMilliseconds'],
        pulumi.decodeInt,
      ),
      sampleSize: pulumi.decodeInput(map['sampleSize'], pulumi.decodeInt),
      successfulSamplesRequired: pulumi.decodeInput(
        map['successfulSamplesRequired'],
        pulumi.decodeInt,
      ),
    );
  }
}
