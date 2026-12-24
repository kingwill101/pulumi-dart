// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flagship_flags_result.dart';

/// Result data returned by getFlagshipFlags.
class const GetFlagshipFlagsInvokeResult({
  /// Cloudflare account ID that owns the Flagship app.
  final String? accountId,

  /// Flagship app ID returned when the app was created.
  final String? appId,

  /// Max items to return (1–200).
  final int? limit,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetFlagshipFlagsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': ?appId,
      'limit': ?limit,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFlagshipFlagsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetFlagshipFlagsResult.fromMap),
      ),
    );
  }
}
