// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_managed_by.dart';
import 'account_settings.dart';
import 'account_unit.dart';

/// {@template pulumi_index_account_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_index_account_account_args_doc}
class const AccountArgs({
  /// Parent container details
  final pulumi.Input<AccountManagedBy?>? managedBy,

  /// Account name, limited to 65 UTF-8 bytes.
  required final pulumi.Input<String> name,

  /// Account settings
  final pulumi.Input<AccountSettings?>? settings,

  /// Set to `true` and omit `unit` to create a standalone Free Account. If provided, this field must be `true`.
  final pulumi.Input<bool?>? standalone,

  /// the type of account being created. For self-serve customers, use standard. for enterprise customers, use enterprise.
  /// Available values: "standard", "enterprise".
  final pulumi.Input<String?>? type,

  /// Information related to the tenant unit. Provide its ID and omit `standalone` to create the Account within an Organization. See https://developers.cloudflare.com/tenant/how-to/manage-accounts/.
  final pulumi.Input<AccountUnit?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedBy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountManagedBy,
            Map<String, dynamic>
          >(managedBy, (value) => value.toMap()),
      'name': name,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'standalone': ?standalone,
      'type': ?type,
      'unit':
          ?pulumi.Input.mapOptionalInputValue<
            AccountUnit,
            Map<String, dynamic>
          >(unit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedBy: pulumi.decodeOptionalObjectInput(
        map['managedBy'],
        AccountManagedBy.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        AccountSettings.fromMap,
      ),
      standalone: pulumi.decodeOptionalInput(
        map['standalone'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      unit: pulumi.decodeOptionalObjectInput(map['unit'], AccountUnit.fromMap),
    );
  }
}
