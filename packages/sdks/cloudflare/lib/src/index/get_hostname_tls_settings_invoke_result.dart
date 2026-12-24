// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hostname_tls_settings_result.dart';

/// Result data returned by getHostnameTlsSettings.
class const GetHostnameTlsSettingsInvokeResult({
  /// Alias for per*page. Defaults to 50 when neither per*page nor limit is provided. Takes precedence over per_page. Values above 1000 are capped at 1000.
  final int? limit,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Number of results to skip. Defaults to 0. Takes precedence over page, including when offset is 0.
  final int? offset,

  /// The items returned by the data source
  final List<GetHostnameTlsSettingsResult>? results,

  /// The TLS Setting name.
  /// The value type depends on the setting:
  final String? settingId,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHostnameTlsSettingsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'settingId': ?settingId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptional(map['offset'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHostnameTlsSettingsResult.fromMap,
        ),
      ),
      settingId: pulumi.decodeOptional(map['settingId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
