// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_compute_beta.dart';

/// Settings controlling the volume of requests, connections and retries to this backend service.
class const CircuitBreakersComputeBeta({
  /// The timeout for new network connections to hosts.
  final pulumi.Input<DurationComputeBeta?>? connectTimeout,

  /// The maximum number of connections to the backend service. If not specified, there is no limit. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  final pulumi.Input<int?>? maxConnections,

  /// The maximum number of pending requests allowed to the backend service. If not specified, there is no limit. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  final pulumi.Input<int?>? maxPendingRequests,

  /// The maximum number of parallel requests that allowed to the backend service. If not specified, there is no limit.
  final pulumi.Input<int?>? maxRequests,

  /// Maximum requests for a single connection to the backend service. This parameter is respected by both the HTTP/1.1 and HTTP/2 implementations. If not specified, there is no limit. Setting this parameter to 1 will effectively disable keep alive. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  final pulumi.Input<int?>? maxRequestsPerConnection,

  /// The maximum number of parallel retries allowed to the backend cluster. If not specified, the default is 1. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  final pulumi.Input<int?>? maxRetries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectTimeout':
          ?pulumi.Input.mapOptionalInputValue<
            DurationComputeBeta,
            Map<String, dynamic>
          >(connectTimeout, (value) => value.toMap()),
      'maxConnections': ?maxConnections,
      'maxPendingRequests': ?maxPendingRequests,
      'maxRequests': ?maxRequests,
      'maxRequestsPerConnection': ?maxRequestsPerConnection,
      'maxRetries': ?maxRetries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectTimeout: pulumi.decodeOptionalObjectInput(
        map['connectTimeout'],
        DurationComputeBeta.fromMap,
      ),
      maxConnections: pulumi.decodeOptionalInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      maxPendingRequests: pulumi.decodeOptionalInput(
        map['maxPendingRequests'],
        pulumi.decodeInt,
      ),
      maxRequests: pulumi.decodeOptionalInput(
        map['maxRequests'],
        pulumi.decodeInt,
      ),
      maxRequestsPerConnection: pulumi.decodeOptionalInput(
        map['maxRequestsPerConnection'],
        pulumi.decodeInt,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
    );
  }
}
