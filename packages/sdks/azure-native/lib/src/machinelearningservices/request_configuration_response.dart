// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scoring requests configuration.
class RequestConfigurationResponse {
  /// The number of maximum concurrent requests per node allowed per deployment. Defaults to 1.
  final pulumi.Input<int?>? maxConcurrentRequestsPerInstance;

  /// The scoring timeout in ISO 8601 format.
  /// Defaults to 5000ms.
  final pulumi.Input<String?>? requestTimeout;

  /// Creates a new [RequestConfigurationResponse].
  /// [maxConcurrentRequestsPerInstance] The number of maximum concurrent requests per node allowed per deployment. Defaults to 1.
  /// [requestTimeout] The scoring timeout in ISO 8601 format.
  new({
    pulumi.Input<int?>? maxConcurrentRequestsPerInstance,
    pulumi.Input<String?>? requestTimeout,
  }) : maxConcurrentRequestsPerInstance =
           maxConcurrentRequestsPerInstance ?? pulumi.Input.fromValue(1),
       requestTimeout = requestTimeout ?? pulumi.Input.fromValue('PT5S');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxConcurrentRequestsPerInstance': ?maxConcurrentRequestsPerInstance,
      'requestTimeout': ?requestTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConcurrentRequestsPerInstance: pulumi.decodeOptionalInput(
        map['maxConcurrentRequestsPerInstance'],
        pulumi.decodeInt,
      ),
      requestTimeout: pulumi.decodeOptionalInput(
        map['requestTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
