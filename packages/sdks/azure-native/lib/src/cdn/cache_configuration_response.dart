// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Caching settings for a caching-type route. To disable caching, do not provide a cacheConfiguration object.
class const CacheConfigurationResponse({
  /// Caching behavior for the requests
  final pulumi.Input<String?>? cacheBehavior,

  /// The duration for which the content needs to be cached. Allowed format is [d.]hh:mm:ss
  final pulumi.Input<String?>? cacheDuration,

  /// Indicates whether content compression is enabled. If compression is enabled, content will be served as compressed if user requests for a compressed version. Content won't be compressed on AzureFrontDoor when requested content is smaller than 1 byte or larger than 1 MB.
  final pulumi.Input<String?>? isCompressionEnabled,

  /// query parameters to include or exclude (comma separated).
  final pulumi.Input<String?>? queryParameters,

  /// Defines how Frontdoor caches requests that include query strings. You can ignore any query strings when caching, ignore specific query strings, cache every request with a unique URL, or cache specific query strings.
  final pulumi.Input<String?>? queryStringCachingBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheBehavior': ?cacheBehavior,
      'cacheDuration': ?cacheDuration,
      'isCompressionEnabled': ?isCompressionEnabled,
      'queryParameters': ?queryParameters,
      'queryStringCachingBehavior': ?queryStringCachingBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheBehavior: pulumi.decodeOptionalInput(
        map['cacheBehavior'],
        pulumi.decodeString,
      ),
      cacheDuration: pulumi.decodeOptionalInput(
        map['cacheDuration'],
        pulumi.decodeString,
      ),
      isCompressionEnabled: pulumi.decodeOptionalInput(
        map['isCompressionEnabled'],
        pulumi.decodeString,
      ),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        pulumi.decodeString,
      ),
      queryStringCachingBehavior: pulumi.decodeOptionalInput(
        map['queryStringCachingBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
