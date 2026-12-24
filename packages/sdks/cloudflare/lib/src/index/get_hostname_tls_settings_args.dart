// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_hostname_tls_settings_get_hostname_tls_settings_args_doc}
/// Arguments for getHostnameTlsSettings.
/// {@endtemplate}
/// {@macro pulumi_index_get_hostname_tls_settings_get_hostname_tls_settings_args_doc}
class const GetHostnameTlsSettingsArgs({
  /// Alias for per*page. Defaults to 50 when neither per*page nor limit is provided. Takes precedence over per_page. Values above 1000 are capped at 1000.
  final pulumi.Input<int?>? limit,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Number of results to skip. Defaults to 0. Takes precedence over page, including when offset is 0.
  final pulumi.Input<int?>? offset,

  /// The TLS Setting name.
  /// The value type depends on the setting:
  required final pulumi.Input<String> settingId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'settingId': settingId,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeInt),
      settingId: pulumi.decodeInput(map['settingId'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
