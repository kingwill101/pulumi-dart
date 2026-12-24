// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendServiceCdnPolicyCacheKeyPolicy({
  /// If true requests to different hosts will be cached separately.
  final pulumi.Input<bool?>? includeHost,

  /// Allows HTTP request headers (by name) to be used in the
  /// cache key.
  final pulumi.Input<List<String>?>? includeHttpHeaders,

  /// Names of cookies to include in cache keys.
  final pulumi.Input<List<String>?>? includeNamedCookies,

  /// If true, http and https requests will be cached separately.
  final pulumi.Input<bool?>? includeProtocol,

  /// If true, include query string parameters in the cache key
  /// according to queryStringWhitelist and
  /// query_string_blacklist. If neither is set, the entire query
  /// string will be included.
  /// If false, the query string will be excluded from the cache
  /// key entirely.
  final pulumi.Input<bool?>? includeQueryString,

  /// Names of query string parameters to exclude in cache keys.
  /// All other parameters will be included. Either specify
  /// queryStringWhitelist or query_string_blacklist, not both.
  /// '&' and '=' will be percent encoded and not treated as
  /// delimiters.
  final pulumi.Input<List<String>?>? queryStringBlacklists,

  /// Names of query string parameters to include in cache keys.
  /// All other parameters will be excluded. Either specify
  /// queryStringWhitelist or query_string_blacklist, not both.
  /// '&' and '=' will be percent encoded and not treated as
  /// delimiters.
  final pulumi.Input<List<String>?>? queryStringWhitelists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeHost': ?includeHost,
      'includeHttpHeaders': ?includeHttpHeaders,
      'includeNamedCookies': ?includeNamedCookies,
      'includeProtocol': ?includeProtocol,
      'includeQueryString': ?includeQueryString,
      'queryStringBlacklists': ?queryStringBlacklists,
      'queryStringWhitelists': ?queryStringWhitelists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeHost: pulumi.decodeOptionalInput(
        map['includeHost'],
        pulumi.decodeBool,
      ),
      includeHttpHeaders: pulumi.decodeOptionalInput(
        map['includeHttpHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeNamedCookies: pulumi.decodeOptionalInput(
        map['includeNamedCookies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeProtocol: pulumi.decodeOptionalInput(
        map['includeProtocol'],
        pulumi.decodeBool,
      ),
      includeQueryString: pulumi.decodeOptionalInput(
        map['includeQueryString'],
        pulumi.decodeBool,
      ),
      queryStringBlacklists: pulumi.decodeOptionalInput(
        map['queryStringBlacklists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryStringWhitelists: pulumi.decodeOptionalInput(
        map['queryStringWhitelists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
