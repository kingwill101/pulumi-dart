// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_hostname_tls_settings_result.dart';

/// Result data returned by getHostnameTlsSettings.
class GetHostnameTlsSettingsInvokeResult {
  /// Alias for per*page. Defaults to 50 when neither per*page nor limit is provided. Takes precedence over per_page. Values above 1000 are capped at 1000.
  final int? limit;
  /// Max items to fetch, default: 1000
  final int? maxItems;
  /// Number of results to skip. Defaults to 0. Takes precedence over page, including when offset is 0.
  final int? offset;
  /// The items returned by the data source
  final List<GetHostnameTlsSettingsResult>? results;
  /// The TLS Setting name.
  /// The value type depends on the setting:
  final String? settingId;
  /// Identifier.
  final String? zoneId;

  /// Creates a new [GetHostnameTlsSettingsInvokeResult].
  /// [limit] Alias for per*page. Defaults to 50 when neither per*page nor limit is provided. Takes precedence over per_page. Values above 1000 are capped at 1000.
  /// [maxItems] Max items to fetch, default: 1000
  /// [offset] Number of results to skip. Defaults to 0. Takes precedence over page, including when offset is 0.
  /// [results] The items returned by the data source
  /// [settingId] The TLS Setting name.
  /// [zoneId] Identifier.
  const GetHostnameTlsSettingsInvokeResult({
    this.limit,
    this.maxItems,
    this.offset,
    this.results,
    this.settingId,
    this.zoneId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'results': ?(() { final guardedValue = results; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetHostnameTlsSettingsResult, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'settingId': ?settingId,
      'zoneId': ?zoneId,
    };
  }

  factory GetHostnameTlsSettingsInvokeResult.fromMap(Map<String, dynamic> map) {
    return GetHostnameTlsSettingsInvokeResult(
      limit: (() { final guardedValue = map['limit']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      maxItems: (() { final guardedValue = map['maxItems']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      offset: (() { final guardedValue = map['offset']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      results: (() { final guardedValue = map['results']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetHostnameTlsSettingsResult>(guardedValue, (value) => GetHostnameTlsSettingsResult.fromMap((value as Map).cast<String, dynamic>())); })(),
      settingId: (() { final guardedValue = map['settingId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      zoneId: (() { final guardedValue = map['zoneId']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
