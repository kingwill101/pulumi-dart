// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_dns_settings_internal_views_name.dart';
import 'get_account_dns_settings_internal_views_result.dart';

/// Result data returned by getAccountDnsSettingsInternalViews.
class const GetAccountDnsSettingsInternalViewsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Direction to order DNS views in.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Whether to match all search requirements or at least one (any). If set to `all`, acts like a logical AND between filters. If set to `any`, acts like a logical OR instead.
  /// Available values: "any", "all".
  final String? match,

  /// Max items to fetch, default: 1000
  final int? maxItems,
  final GetAccountDnsSettingsInternalViewsName? name,

  /// Field to order DNS views by.
  /// Available values: "name", "created*on", "modified*on".
  final String? order,

  /// The items returned by the data source
  final List<GetAccountDnsSettingsInternalViewsResult>? results,

  /// A zone ID that exists in the zones list for the view.
  final String? zoneId,

  /// A zone name that exists in the zones list for the view.
  final String? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'match': ?match,
      'maxItems': ?maxItems,
      'name': ?name?.toMap(),
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountDnsSettingsInternalViewsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      match: pulumi.decodeOptional(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeNullableObject(
        map['name'],
        GetAccountDnsSettingsInternalViewsName.fromMap,
      ),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountDnsSettingsInternalViewsResult.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptional(map['zoneName'], pulumi.decodeString),
    );
  }
}
