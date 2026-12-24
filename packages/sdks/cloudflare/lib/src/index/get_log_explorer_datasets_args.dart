// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_log_explorer_datasets_get_log_explorer_datasets_args_doc}
/// Arguments for getLogExplorerDatasets.
/// {@endtemplate}
/// {@macro pulumi_index_get_log_explorer_datasets_get_log_explorer_datasets_args_doc}
class const GetLogExplorerDatasetsArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Set to true to include zone-scoped datasets belonging to this account. Only supported with account_id.
  final pulumi.Input<bool?>? includeZones,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'includeZones': ?includeZones,
      'maxItems': ?maxItems,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      includeZones: pulumi.decodeOptionalInput(
        map['includeZones'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
