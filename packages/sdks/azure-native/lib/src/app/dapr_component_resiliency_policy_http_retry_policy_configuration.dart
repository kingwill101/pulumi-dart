// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_component_resiliency_policy_http_retry_back_off_configuration.dart';

/// Dapr Component Resiliency Policy HTTP Retry Policy Configuration.
class const DaprComponentResiliencyPolicyHttpRetryPolicyConfiguration({
  /// The optional maximum number of retries
  final pulumi.Input<int?>? maxRetries,

  /// The optional retry backoff configuration
  final pulumi.Input<
    DaprComponentResiliencyPolicyHttpRetryBackOffConfiguration?
  >?
  retryBackOff,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxRetries': ?maxRetries,
      'retryBackOff':
          ?pulumi.Input.mapOptionalInputValue<
            DaprComponentResiliencyPolicyHttpRetryBackOffConfiguration,
            Map<String, dynamic>
          >(retryBackOff, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      retryBackOff: pulumi.decodeOptionalObjectInput(
        map['retryBackOff'],
        DaprComponentResiliencyPolicyHttpRetryBackOffConfiguration.fromMap,
      ),
    );
  }
}
