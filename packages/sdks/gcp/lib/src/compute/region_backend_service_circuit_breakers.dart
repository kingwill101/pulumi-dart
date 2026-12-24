// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_backend_service_circuit_breakers_connect_timeout.dart';

class const RegionBackendServiceCircuitBreakers({
  /// (Optional, Beta)
  /// The timeout for new network connections to hosts.
  /// Structure is documented below.
  final pulumi.Input<RegionBackendServiceCircuitBreakersConnectTimeout?>?
  connectTimeout,

  /// The maximum number of connections to the backend cluster.
  /// Defaults to 1024.
  final pulumi.Input<int?>? maxConnections,

  /// The maximum number of pending requests to the backend cluster.
  /// Defaults to 1024.
  final pulumi.Input<int?>? maxPendingRequests,

  /// The maximum number of parallel requests to the backend cluster.
  /// Defaults to 1024.
  final pulumi.Input<int?>? maxRequests,

  /// Maximum requests for a single backend connection. This parameter
  /// is respected by both the HTTP/1.1 and HTTP/2 implementations. If
  /// not specified, there is no limit. Setting this parameter to 1
  /// will effectively disable keep alive.
  final pulumi.Input<int?>? maxRequestsPerConnection,

  /// The maximum number of parallel retries to the backend cluster.
  /// Defaults to 3.
  final pulumi.Input<int?>? maxRetries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectTimeout':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceCircuitBreakersConnectTimeout,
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
        RegionBackendServiceCircuitBreakersConnectTimeout.fromMap,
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
