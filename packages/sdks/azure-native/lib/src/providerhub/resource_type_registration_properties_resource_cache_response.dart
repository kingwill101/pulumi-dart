// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource cache options.
class const ResourceTypeRegistrationPropertiesResourceCacheResponse({
  /// Enable resource cache.
  final pulumi.Input<bool?>? enableResourceCache,

  /// Resource cache expiration timespan. This is a TimeSpan property.
  final pulumi.Input<String?>? resourceCacheExpirationTimespan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableResourceCache': ?enableResourceCache,
      'resourceCacheExpirationTimespan': ?resourceCacheExpirationTimespan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableResourceCache: pulumi.decodeOptionalInput(
        map['enableResourceCache'],
        pulumi.decodeBool,
      ),
      resourceCacheExpirationTimespan: pulumi.decodeOptionalInput(
        map['resourceCacheExpirationTimespan'],
        pulumi.decodeString,
      ),
    );
  }
}
