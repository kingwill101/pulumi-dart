// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHostnameTlsSettingsResult({
  /// This is the time the tls setting was originally created for this hostname.
  required final pulumi.Input<String> createdAt,

  /// The hostname for which the tls settings are set.
  required final pulumi.Input<String> hostname,

  /// Deployment status for the given tls setting.
  required final pulumi.Input<String> status,

  /// This is the time the tls setting was updated.
  required final pulumi.Input<String> updatedAt,

  /// The TLS setting value.
  /// The type depends on the `settingId` used in the request path:
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'hostname': hostname,
      'status': status,
      'updatedAt': updatedAt,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
