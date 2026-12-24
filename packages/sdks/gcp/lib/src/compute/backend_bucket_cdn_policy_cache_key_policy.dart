// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendBucketCdnPolicyCacheKeyPolicy({
  /// Allows HTTP request headers (by name) to be used in the
  /// cache key.
  final pulumi.Input<List<String>?>? includeHttpHeaders,

  /// Names of query string parameters to include in cache keys.
  /// Default parameters are always included. '&' and '=' will
  /// be percent encoded and not treated as delimiters.
  final pulumi.Input<List<String>?>? queryStringWhitelists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeHttpHeaders': ?includeHttpHeaders,
      'queryStringWhitelists': ?queryStringWhitelists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeHttpHeaders: pulumi.decodeOptionalInput(
        map['includeHttpHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryStringWhitelists: pulumi.decodeOptionalInput(
        map['queryStringWhitelists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
