// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_organizational_unit_child_accounts_get_organizational_unit_child_accounts_args_doc}
/// Arguments for getOrganizationalUnitChildAccounts.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_organizational_unit_child_accounts_get_organizational_unit_child_accounts_args_doc}
class const GetOrganizationalUnitChildAccountsArgs({
  /// Parent ID of the accounts.
  required final pulumi.Input<String> parentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parentId': parentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentId: pulumi.decodeInput(map['parentId'], pulumi.decodeString),
    );
  }
}
