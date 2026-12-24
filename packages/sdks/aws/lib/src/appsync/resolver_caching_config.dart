// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResolverCachingConfig({
  /// Caching keys for a resolver that has caching activated. Valid values are entries from the $context.arguments, $context.source, and $context.identity maps.
  final pulumi.Input<List<String>?>? cachingKeys,

  /// TTL in seconds for a resolver that has caching activated. Valid values are between `1` and `3600` seconds.
  final pulumi.Input<int?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cachingKeys': ?cachingKeys, 'ttl': ?ttl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachingKeys: pulumi.decodeOptionalInput(
        map['cachingKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
