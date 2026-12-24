// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_backend_service_circuit_breaker_connect_timeout.dart';

class const GetRegionBackendServiceCircuitBreaker({
  /// The timeout for new network connections to hosts.
  required final pulumi.Input<
    List<GetRegionBackendServiceCircuitBreakerConnectTimeout>
  >
  connectTimeouts,

  /// The maximum number of connections to the backend cluster.
  /// Defaults to 1024.
  required final pulumi.Input<int> maxConnections,

  /// The maximum number of pending requests to the backend cluster.
  /// Defaults to 1024.
  required final pulumi.Input<int> maxPendingRequests,

  /// The maximum number of parallel requests to the backend cluster.
  /// Defaults to 1024.
  required final pulumi.Input<int> maxRequests,

  /// Maximum requests for a single backend connection. This parameter
  /// is respected by both the HTTP/1.1 and HTTP/2 implementations. If
  /// not specified, there is no limit. Setting this parameter to 1
  /// will effectively disable keep alive.
  required final pulumi.Input<int> maxRequestsPerConnection,

  /// The maximum number of parallel retries to the backend cluster.
  /// Defaults to 3.
  required final pulumi.Input<int> maxRetries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectTimeouts':
          pulumi.Input.mapInputValue<
            List<GetRegionBackendServiceCircuitBreakerConnectTimeout>,
            List<Map<String, dynamic>>
          >(
            connectTimeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionBackendServiceCircuitBreakerConnectTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxConnections': maxConnections,
      'maxPendingRequests': maxPendingRequests,
      'maxRequests': maxRequests,
      'maxRequestsPerConnection': maxRequestsPerConnection,
      'maxRetries': maxRetries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectTimeouts: pulumi.decodeInput(
        map['connectTimeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceCircuitBreakerConnectTimeout.fromMap,
        ),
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
