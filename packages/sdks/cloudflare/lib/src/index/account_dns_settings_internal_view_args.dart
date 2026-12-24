// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_account_dns_settings_internal_view_account_dns_settings_internal_view_args_doc}
/// The set of arguments for AccountDnsSettingsInternalView.
/// {@endtemplate}
/// {@macro pulumi_index_account_dns_settings_internal_view_account_dns_settings_internal_view_args_doc}
class const AccountDnsSettingsInternalViewArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// The name of the view.
  required final pulumi.Input<String> name,

  /// The list of zones linked to this view.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': name,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
