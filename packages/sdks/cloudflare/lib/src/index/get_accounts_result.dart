// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_accounts_result_legacy_flags.dart';
import 'get_accounts_result_managed_by.dart';
import 'get_accounts_result_settings.dart';

class const GetAccountsResult({
  /// Timestamp for the creation of the account
  required final pulumi.Input<String> createdOn,

  /// Identifier
  required final pulumi.Input<String> id,

  /// Legacy account flags.
  required final pulumi.Input<GetAccountsResultLegacyFlags> legacyFlags,

  /// Parent container details
  required final pulumi.Input<GetAccountsResultManagedBy> managedBy,

  /// Account name. When creating or updating an account, the name is limited to 65 UTF-8 bytes.
  required final pulumi.Input<String> name,

  /// Account settings
  required final pulumi.Input<GetAccountsResultSettings> settings,

  /// Available values: "standard", "enterprise".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'id': id,
      'legacyFlags':
          pulumi.Input.mapInputValue<
            GetAccountsResultLegacyFlags,
            Map<String, dynamic>
          >(legacyFlags, (value) => value.toMap()),
      'managedBy':
          pulumi.Input.mapInputValue<
            GetAccountsResultManagedBy,
            Map<String, dynamic>
          >(managedBy, (value) => value.toMap()),
      'name': name,
      'settings':
          pulumi.Input.mapInputValue<
            GetAccountsResultSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      legacyFlags: pulumi.decodeObjectInput(
        map['legacyFlags'],
        GetAccountsResultLegacyFlags.fromMap,
      ),
      managedBy: pulumi.decodeObjectInput(
        map['managedBy'],
        GetAccountsResultManagedBy.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        GetAccountsResultSettings.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
