// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudGatewayLocalResponseCachePerInstance({
  /// Specifies the maximum size of cache (10MB, 900KB, 1GB...) to determine if the cache needs to evict some entries.
  final pulumi.Input<String?>? size,

  /// Specifies the time before a cached entry is expired (300s, 5m, 1h...).
  final pulumi.Input<String?>? timeToLive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size, 'timeToLive': ?timeToLive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeString,
      ),
    );
  }
}
