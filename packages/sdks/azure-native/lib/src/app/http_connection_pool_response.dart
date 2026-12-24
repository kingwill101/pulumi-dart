// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines parameters for http connection pooling
class const HttpConnectionPoolResponse({
  /// Maximum number of pending http1 requests allowed
  final pulumi.Input<int?>? http1MaxPendingRequests,

  /// Maximum number of http2 requests allowed
  final pulumi.Input<int?>? http2MaxRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'http1MaxPendingRequests': ?http1MaxPendingRequests,
      'http2MaxRequests': ?http2MaxRequests,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      http1MaxPendingRequests: pulumi.decodeOptionalInput(
        map['http1MaxPendingRequests'],
        pulumi.decodeInt,
      ),
      http2MaxRequests: pulumi.decodeOptionalInput(
        map['http2MaxRequests'],
        pulumi.decodeInt,
      ),
    );
  }
}
