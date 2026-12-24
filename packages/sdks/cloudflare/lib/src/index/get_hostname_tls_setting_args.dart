// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_hostname_tls_setting_get_hostname_tls_setting_args_doc}
/// Arguments for getHostnameTlsSetting.
/// {@endtemplate}
/// {@macro pulumi_index_get_hostname_tls_setting_get_hostname_tls_setting_args_doc}
class const GetHostnameTlsSettingArgs({
  /// The hostname for which the tls settings are set.
  required final pulumi.Input<String> hostname,

  /// The TLS Setting name.
  /// The value type depends on the setting:
  required final pulumi.Input<String> settingId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'settingId': settingId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      settingId: pulumi.decodeInput(map['settingId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
