// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Caching settings for a caching-type route. To disable caching, do not provide a cacheConfiguration object.
class const CacheConfigurationResponse({
  /// The duration for which the content needs to be cached. Allowed format is in ISO 8601 format (http://en.wikipedia.org/wiki/ISO_8601#Durations). HTTP requires the value to be no more than a year
  final pulumi.Input<String?>? cacheDuration,

  /// Whether to use dynamic compression for cached content
  final pulumi.Input<String?>? dynamicCompression,

  /// Treatment of URL query terms when forming the cache key.
  final pulumi.Input<String?>? queryParameterStripDirective,

  /// query parameters to include or exclude (comma separated).
  final pulumi.Input<String?>? queryParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheDuration': ?cacheDuration,
      'dynamicCompression': ?dynamicCompression,
      'queryParameterStripDirective': ?queryParameterStripDirective,
      'queryParameters': ?queryParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheDuration: pulumi.decodeOptionalInput(
        map['cacheDuration'],
        pulumi.decodeString,
      ),
      dynamicCompression: pulumi.decodeOptionalInput(
        map['dynamicCompression'],
        pulumi.decodeString,
      ),
      queryParameterStripDirective: pulumi.decodeOptionalInput(
        map['queryParameterStripDirective'],
        pulumi.decodeString,
      ),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        pulumi.decodeString,
      ),
    );
  }
}
