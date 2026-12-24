// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify CDN TTLs for response error codes.
class const BackendServiceCdnPolicyNegativeCachingPolicyResponseComputeBeta({
  /// The HTTP status code to define a TTL against. Only HTTP status codes 300, 301, 302, 307, 308, 404, 405, 410, 421, 451 and 501 are can be specified as values, and you cannot specify a status code more than once.
  required final pulumi.Input<int> code,

  /// The TTL (in seconds) for which to cache responses with the corresponding status code. The maximum allowed value is 1800s (30 minutes), noting that infrequently accessed objects may be evicted from the cache before the defined TTL.
  required final pulumi.Input<int> ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'ttl': ttl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeInt),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
