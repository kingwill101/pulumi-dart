// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Spring Cloud Gateway local response cache per instance properties.
class const GatewayLocalResponseCachePerInstancePropertiesResponse({
  /// The type of the response cache.
  /// Expected value is 'LocalCachePerInstance'.
  required final pulumi.Input<String> responseCacheType,

  /// Maximum size of cache (10MB, 900KB, 1GB...) to determine if the cache needs to evict some entries
  final pulumi.Input<String?>? size,

  /// Time before a cached entry is expired (300s, 5m, 1h...)
  final pulumi.Input<String?>? timeToLive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'responseCacheType': responseCacheType,
      'size': ?size,
      'timeToLive': ?timeToLive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      responseCacheType: pulumi.decodeInput(
        map['responseCacheType'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeString,
      ),
    );
  }
}
