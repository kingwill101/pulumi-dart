// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dapr Component Resiliency Policy HTTP Retry Backoff Configuration.
class const DaprComponentResiliencyPolicyHttpRetryBackOffConfigurationResponse({
  /// The optional initial delay in milliseconds before an operation is retried
  final pulumi.Input<int?>? initialDelayInMilliseconds,

  /// The optional maximum time interval in milliseconds between retry attempts
  final pulumi.Input<int?>? maxIntervalInMilliseconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialDelayInMilliseconds': ?initialDelayInMilliseconds,
      'maxIntervalInMilliseconds': ?maxIntervalInMilliseconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialDelayInMilliseconds: pulumi.decodeOptionalInput(
        map['initialDelayInMilliseconds'],
        pulumi.decodeInt,
      ),
      maxIntervalInMilliseconds: pulumi.decodeOptionalInput(
        map['maxIntervalInMilliseconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
