// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_hostname_tls_settings_get_hostname_tls_settings_args_doc}
/// Arguments for getHostnameTlsSettings.
/// {@endtemplate}
/// {@macro pulumi_index_get_hostname_tls_settings_get_hostname_tls_settings_args_doc}
class GetHostnameTlsSettingsArgs {
  /// Alias for per*page. Defaults to 50 when neither per*page nor limit is provided. Takes precedence over per_page. Values above 1000 are capped at 1000.
  final pulumi.Input<int?>? limit;
  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems;
  /// Number of results to skip. Defaults to 0. Takes precedence over page, including when offset is 0.
  final pulumi.Input<int?>? offset;
  /// The TLS Setting name.
  /// The value type depends on the setting:
  final pulumi.Input<String> settingId;
  /// Identifier.
  final pulumi.Input<String> zoneId;

  /// Creates a new [GetHostnameTlsSettingsArgs].
  /// [limit] Alias for per*page. Defaults to 50 when neither per*page nor limit is provided. Takes precedence over per_page. Values above 1000 are capped at 1000.
  /// [maxItems] Max items to fetch, default: 1000
  /// [offset] Number of results to skip. Defaults to 0. Takes precedence over page, including when offset is 0.
  /// [settingId] The TLS Setting name.
  /// [zoneId] Identifier.
  const GetHostnameTlsSettingsArgs({
    this.limit,
    this.maxItems,
    this.offset,
    required this.settingId,
    required this.zoneId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'settingId': settingId,
      'zoneId': zoneId,
    };
  }

  factory GetHostnameTlsSettingsArgs.fromMap(Map<String, dynamic> map) {
    return GetHostnameTlsSettingsArgs(
      limit: (() { final guardedValue = map['limit']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      maxItems: (() { final guardedValue = map['maxItems']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      offset: (() { final guardedValue = map['offset']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      settingId: pulumi.Input.fromValue(map['settingId'] as String),
      zoneId: pulumi.Input.fromValue(map['zoneId'] as String),
    );
  }
}
