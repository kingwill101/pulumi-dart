// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HostnameTlsSetting resources.
class const HostnameTlsSettingState({
  /// This is the time the tls setting was originally created for this hostname.
  final pulumi.Input<String?>? createdAt,

  /// The hostname for which the tls settings are set.
  final pulumi.Input<String?>? hostname,

  /// The TLS Setting name.
  /// The value type depends on the setting:
  final pulumi.Input<String?>? settingId,

  /// Deployment status for the given tls setting.
  final pulumi.Input<String?>? status,

  /// This is the time the tls setting was updated.
  final pulumi.Input<String?>? updatedAt,

  /// The TLS setting value.
  /// The type depends on the `settingId` used in the request path:
  final pulumi.Input<dynamic>? value,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      settingId: pulumi.decodeOptionalInput(
        map['settingId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
