// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_beta.dart';

/// Settings controlling the volume of requests, connections and retries to this backend service.
class const CircuitBreakersResponseComputeBeta({
  /// The timeout for new network connections to hosts.
  required final pulumi.Input<DurationResponseComputeBeta> connectTimeout,

  /// The maximum number of connections to the backend service. If not specified, there is no limit. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  required final pulumi.Input<int> maxConnections,

  /// The maximum number of pending requests allowed to the backend service. If not specified, there is no limit. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  required final pulumi.Input<int> maxPendingRequests,

  /// The maximum number of parallel requests that allowed to the backend service. If not specified, there is no limit.
  required final pulumi.Input<int> maxRequests,

  /// Maximum requests for a single connection to the backend service. This parameter is respected by both the HTTP/1.1 and HTTP/2 implementations. If not specified, there is no limit. Setting this parameter to 1 will effectively disable keep alive. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  required final pulumi.Input<int> maxRequestsPerConnection,

  /// The maximum number of parallel retries allowed to the backend cluster. If not specified, the default is 1. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  required final pulumi.Input<int> maxRetries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectTimeout':
          pulumi.Input.mapInputValue<
            DurationResponseComputeBeta,
            Map<String, dynamic>
          >(connectTimeout, (value) => value.toMap()),
      'maxConnections': maxConnections,
      'maxPendingRequests': maxPendingRequests,
      'maxRequests': maxRequests,
      'maxRequestsPerConnection': maxRequestsPerConnection,
      'maxRetries': maxRetries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectTimeout: pulumi.decodeObjectInput(
        map['connectTimeout'],
        DurationResponseComputeBeta.fromMap,
      ),
      maxConnections: pulumi.decodeInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      maxPendingRequests: pulumi.decodeInput(
        map['maxPendingRequests'],
        pulumi.decodeInt,
      ),
      maxRequests: pulumi.decodeInput(map['maxRequests'], pulumi.decodeInt),
      maxRequestsPerConnection: pulumi.decodeInput(
        map['maxRequestsPerConnection'],
        pulumi.decodeInt,
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
    );
  }
}
