// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_hostname_tls_setting_hostname_tls_setting_args_doc}
/// The set of arguments for HostnameTlsSetting.
/// {@endtemplate}
/// {@macro pulumi_index_hostname_tls_setting_hostname_tls_setting_args_doc}
class const HostnameTlsSettingArgs({
  /// The hostname for which the tls settings are set.
  required final pulumi.Input<String> hostname,

  /// The TLS Setting name.
  /// The value type depends on the setting:
  required final pulumi.Input<String> settingId,

  /// The TLS setting value.
  /// The type depends on the `settingId` used in the request path:
  required final pulumi.Input<dynamic> value,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'settingId': settingId,
      'value': value,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      settingId: pulumi.decodeInput(map['settingId'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], (value) => value),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
