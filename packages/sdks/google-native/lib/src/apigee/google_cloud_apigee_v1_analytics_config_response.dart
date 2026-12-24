// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the Analytics add-on.
class const GoogleCloudApigeeV1AnalyticsConfigResponse({
  /// Whether the Analytics add-on is enabled.
  required final pulumi.Input<bool> enabled,

  /// Time at which the Analytics add-on expires in milliseconds since epoch. If unspecified, the add-on will never expire.
  required final pulumi.Input<String> expireTimeMillis,

  /// The state of the Analytics add-on.
  required final pulumi.Input<String> state,

  /// The latest update time.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'expireTimeMillis': expireTimeMillis,
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expireTimeMillis: pulumi.decodeInput(
        map['expireTimeMillis'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
