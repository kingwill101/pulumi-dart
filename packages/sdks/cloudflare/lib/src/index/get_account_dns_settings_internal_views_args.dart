// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_dns_settings_internal_views_name.dart';

/// {@template pulumi_index_get_account_dns_settings_internal_views_get_account_dns_settings_internal_views_args_doc}
/// Arguments for getAccountDnsSettingsInternalViews.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_dns_settings_internal_views_get_account_dns_settings_internal_views_args_doc}
class const GetAccountDnsSettingsInternalViewsArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Direction to order DNS views in.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Whether to match all search requirements or at least one (any). If set to `all`, acts like a logical AND between filters. If set to `any`, acts like a logical OR instead.
  /// Available values: "any", "all".
  final pulumi.Input<String?>? match,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<GetAccountDnsSettingsInternalViewsName?>? name,

  /// Field to order DNS views by.
  /// Available values: "name", "created*on", "modified*on".
  final pulumi.Input<String?>? order,

  /// A zone ID that exists in the zones list for the view.
  final pulumi.Input<String?>? zoneId,

  /// A zone name that exists in the zones list for the view.
  final pulumi.Input<String?>? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'match': ?match,
      'maxItems': ?maxItems,
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccountDnsSettingsInternalViewsName,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'order': ?order,
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalObjectInput(
        map['name'],
        GetAccountDnsSettingsInternalViewsName.fromMap,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
    );
  }
}
