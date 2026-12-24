// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message containing what to include in the cache key for a request for Cloud CDN.
class const BackendBucketCdnPolicyCacheKeyPolicyResponseComputeBeta({
  /// Allows HTTP request headers (by name) to be used in the cache key.
  required final pulumi.Input<List<String>> includeHttpHeaders,

  /// Names of query string parameters to include in cache keys. Default parameters are always included. '&' and '=' will be percent encoded and not treated as delimiters.
  required final pulumi.Input<List<String>> queryStringWhitelist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeHttpHeaders': includeHttpHeaders,
      'queryStringWhitelist': queryStringWhitelist,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeHttpHeaders: pulumi.decodeInput(
        map['includeHttpHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryStringWhitelist: pulumi.decodeInput(
        map['queryStringWhitelist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
