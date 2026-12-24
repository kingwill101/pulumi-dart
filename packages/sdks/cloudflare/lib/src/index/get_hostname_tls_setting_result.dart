// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHostnameTlsSetting.
class const GetHostnameTlsSettingResult({
  /// This is the time the tls setting was originally created for this hostname.
  final String? createdAt,

  /// The hostname for which the tls settings are set.
  final String? hostname,

  /// The TLS Setting name.
  /// The value type depends on the setting:
  final String? settingId,

  /// Deployment status for the given tls setting.
  final String? status,

  /// This is the time the tls setting was updated.
  final String? updatedAt,

  /// The TLS setting value.
  /// The type depends on the `settingId` used in the request path:
  final String? value,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'hostname': ?hostname,
      'settingId': ?settingId,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'value': ?value,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      settingId: pulumi.decodeOptional(map['settingId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
