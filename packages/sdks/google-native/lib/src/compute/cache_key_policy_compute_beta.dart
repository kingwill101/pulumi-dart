// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message containing what to include in the cache key for a request for Cloud CDN.
class const CacheKeyPolicyComputeBeta({
  /// If true, requests to different hosts will be cached separately.
  final pulumi.Input<bool?>? includeHost,

  /// Allows HTTP request headers (by name) to be used in the cache key.
  final pulumi.Input<List<String>?>? includeHttpHeaders,

  /// Allows HTTP cookies (by name) to be used in the cache key. The name=value pair will be used in the cache key Cloud CDN generates.
  final pulumi.Input<List<String>?>? includeNamedCookies,

  /// If true, http and https requests will be cached separately.
  final pulumi.Input<bool?>? includeProtocol,

  /// If true, include query string parameters in the cache key according to query_string_whitelist and query_string_blacklist. If neither is set, the entire query string will be included. If false, the query string will be excluded from the cache key entirely.
  final pulumi.Input<bool?>? includeQueryString,

  /// Names of query string parameters to exclude in cache keys. All other parameters will be included. Either specify query_string_whitelist or query_string_blacklist, not both. '&' and '=' will be percent encoded and not treated as delimiters.
  final pulumi.Input<List<String>?>? queryStringBlacklist,

  /// Names of query string parameters to include in cache keys. All other parameters will be excluded. Either specify query_string_whitelist or query_string_blacklist, not both. '&' and '=' will be percent encoded and not treated as delimiters.
  final pulumi.Input<List<String>?>? queryStringWhitelist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeHost': ?includeHost,
      'includeHttpHeaders': ?includeHttpHeaders,
      'includeNamedCookies': ?includeNamedCookies,
      'includeProtocol': ?includeProtocol,
      'includeQueryString': ?includeQueryString,
      'queryStringBlacklist': ?queryStringBlacklist,
      'queryStringWhitelist': ?queryStringWhitelist,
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
      queryStringBlacklist: pulumi.decodeOptionalInput(
        map['queryStringBlacklist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryStringWhitelist: pulumi.decodeOptionalInput(
        map['queryStringWhitelist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
