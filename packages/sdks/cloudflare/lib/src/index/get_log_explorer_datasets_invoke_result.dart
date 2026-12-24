// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_explorer_datasets_result.dart';

/// Result data returned by getLogExplorerDatasets.
class const GetLogExplorerDatasetsInvokeResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// Set to true to include zone-scoped datasets belonging to this account. Only supported with account_id.
  final bool? includeZones,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetLogExplorerDatasetsResult>? results,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'includeZones': ?includeZones,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLogExplorerDatasetsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      includeZones: pulumi.decodeOptional(
        map['includeZones'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLogExplorerDatasetsResult.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
