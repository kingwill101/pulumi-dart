// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MethodSettingsSettings({
  /// Whether the cached responses are encrypted.
  final pulumi.Input<bool?>? cacheDataEncrypted,

  /// Time to live (TTL), in seconds, for cached responses. The higher the TTL, the longer the response will be cached.
  final pulumi.Input<int?>? cacheTtlInSeconds,

  /// Whether responses should be cached and returned for requests. A cache cluster must be enabled on the stage for responses to be cached.
  final pulumi.Input<bool?>? cachingEnabled,

  /// Whether data trace logging is enabled for this method, which effects the log entries pushed to Amazon CloudWatch Logs.
  final pulumi.Input<bool?>? dataTraceEnabled,

  /// Logging level for this method, which effects the log entries pushed to Amazon CloudWatch Logs. The available levels are `OFF`, `ERROR`, and `INFO`.
  final pulumi.Input<String?>? loggingLevel,

  /// Whether Amazon CloudWatch metrics are enabled for this method.
  final pulumi.Input<bool?>? metricsEnabled,

  /// Whether authorization is required for a cache invalidation request.
  final pulumi.Input<bool?>? requireAuthorizationForCacheControl,

  /// Throttling burst limit. Default: `-1` (throttling disabled).
  final pulumi.Input<int?>? throttlingBurstLimit,

  /// Throttling rate limit. Default: `-1` (throttling disabled).
  final pulumi.Input<double?>? throttlingRateLimit,

  /// How to handle unauthorized requests for cache invalidation. The available values are `FAIL_WITH_403`, `SUCCEED_WITH_RESPONSE_HEADER`, `SUCCEED_WITHOUT_RESPONSE_HEADER`.
  final pulumi.Input<String?>? unauthorizedCacheControlHeaderStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheDataEncrypted': ?cacheDataEncrypted,
      'cacheTtlInSeconds': ?cacheTtlInSeconds,
      'cachingEnabled': ?cachingEnabled,
      'dataTraceEnabled': ?dataTraceEnabled,
      'loggingLevel': ?loggingLevel,
      'metricsEnabled': ?metricsEnabled,
      'requireAuthorizationForCacheControl':
          ?requireAuthorizationForCacheControl,
      'throttlingBurstLimit': ?throttlingBurstLimit,
      'throttlingRateLimit': ?throttlingRateLimit,
      'unauthorizedCacheControlHeaderStrategy':
          ?unauthorizedCacheControlHeaderStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheDataEncrypted: pulumi.decodeOptionalInput(
        map['cacheDataEncrypted'],
        pulumi.decodeBool,
      ),
      cacheTtlInSeconds: pulumi.decodeOptionalInput(
        map['cacheTtlInSeconds'],
        pulumi.decodeInt,
      ),
      cachingEnabled: pulumi.decodeOptionalInput(
        map['cachingEnabled'],
        pulumi.decodeBool,
      ),
      dataTraceEnabled: pulumi.decodeOptionalInput(
        map['dataTraceEnabled'],
        pulumi.decodeBool,
      ),
      loggingLevel: pulumi.decodeOptionalInput(
        map['loggingLevel'],
        pulumi.decodeString,
      ),
      metricsEnabled: pulumi.decodeOptionalInput(
        map['metricsEnabled'],
        pulumi.decodeBool,
      ),
      requireAuthorizationForCacheControl: pulumi.decodeOptionalInput(
        map['requireAuthorizationForCacheControl'],
        pulumi.decodeBool,
      ),
      throttlingBurstLimit: pulumi.decodeOptionalInput(
        map['throttlingBurstLimit'],
        pulumi.decodeInt,
      ),
      throttlingRateLimit: pulumi.decodeOptionalInput(
        map['throttlingRateLimit'],
        pulumi.decodeNumber,
      ),
      unauthorizedCacheControlHeaderStrategy: pulumi.decodeOptionalInput(
        map['unauthorizedCacheControlHeaderStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
