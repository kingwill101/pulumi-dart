// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_dns_settings_internal_view_filter.dart';

/// {@template pulumi_index_get_account_dns_settings_internal_view_get_account_dns_settings_internal_view_args_doc}
/// Arguments for getAccountDnsSettingsInternalView.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_dns_settings_internal_view_get_account_dns_settings_internal_view_args_doc}
class const GetAccountDnsSettingsInternalViewArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetAccountDnsSettingsInternalViewFilter?>? filter,

  /// Identifier.
  final pulumi.Input<String?>? viewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccountDnsSettingsInternalViewFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'viewId': ?viewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetAccountDnsSettingsInternalViewFilter.fromMap,
      ),
      viewId: pulumi.decodeOptionalInput(map['viewId'], pulumi.decodeString),
    );
  }
}
