// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_organizational_unit_descendant_accounts_get_organizational_unit_descendant_accounts_args_doc}
/// Arguments for getOrganizationalUnitDescendantAccounts.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_organizational_unit_descendant_accounts_get_organizational_unit_descendant_accounts_args_doc}
class const GetOrganizationalUnitDescendantAccountsArgs({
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
