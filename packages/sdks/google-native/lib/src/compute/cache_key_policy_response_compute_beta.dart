// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message containing what to include in the cache key for a request for Cloud CDN.
class const CacheKeyPolicyResponseComputeBeta({
  /// If true, requests to different hosts will be cached separately.
  required final pulumi.Input<bool> includeHost,

  /// Allows HTTP request headers (by name) to be used in the cache key.
  required final pulumi.Input<List<String>> includeHttpHeaders,

  /// Allows HTTP cookies (by name) to be used in the cache key. The name=value pair will be used in the cache key Cloud CDN generates.
  required final pulumi.Input<List<String>> includeNamedCookies,

  /// If true, http and https requests will be cached separately.
  required final pulumi.Input<bool> includeProtocol,

  /// If true, include query string parameters in the cache key according to query_string_whitelist and query_string_blacklist. If neither is set, the entire query string will be included. If false, the query string will be excluded from the cache key entirely.
  required final pulumi.Input<bool> includeQueryString,

  /// Names of query string parameters to exclude in cache keys. All other parameters will be included. Either specify query_string_whitelist or query_string_blacklist, not both. '&' and '=' will be percent encoded and not treated as delimiters.
  required final pulumi.Input<List<String>> queryStringBlacklist,

  /// Names of query string parameters to include in cache keys. All other parameters will be excluded. Either specify query_string_whitelist or query_string_blacklist, not both. '&' and '=' will be percent encoded and not treated as delimiters.
  required final pulumi.Input<List<String>> queryStringWhitelist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeHost': includeHost,
      'includeHttpHeaders': includeHttpHeaders,
      'includeNamedCookies': includeNamedCookies,
      'includeProtocol': includeProtocol,
      'includeQueryString': includeQueryString,
      'queryStringBlacklist': queryStringBlacklist,
      'queryStringWhitelist': queryStringWhitelist,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeHost: pulumi.decodeInput(map['includeHost'], pulumi.decodeBool),
      includeHttpHeaders: pulumi.decodeInput(
        map['includeHttpHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeNamedCookies: pulumi.decodeInput(
        map['includeNamedCookies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeProtocol: pulumi.decodeInput(
        map['includeProtocol'],
        pulumi.decodeBool,
      ),
      includeQueryString: pulumi.decodeInput(
        map['includeQueryString'],
        pulumi.decodeBool,
      ),
      queryStringBlacklist: pulumi.decodeInput(
        map['queryStringBlacklist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryStringWhitelist: pulumi.decodeInput(
        map['queryStringWhitelist'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
