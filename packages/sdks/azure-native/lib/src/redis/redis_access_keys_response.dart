// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Redis cache access keys.
class const RedisAccessKeysResponse({
  /// The current primary key that clients can use to authenticate with Redis cache.
  required final pulumi.Input<String> primaryKey,

  /// The current secondary key that clients can use to authenticate with Redis cache.
  required final pulumi.Input<String> secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryKey': primaryKey,
      'secondaryKey': secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryKey: pulumi.decodeInput(map['primaryKey'], pulumi.decodeString),
      secondaryKey: pulumi.decodeInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
