// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organizational_unit_descendant_accounts_account.dart';

/// Result data returned by getOrganizationalUnitDescendantAccounts.
class const GetOrganizationalUnitDescendantAccountsResult({
  /// List of child accounts, which have the following attributes:
  final List<GetOrganizationalUnitDescendantAccountsAccount>? accounts,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?switch (accounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrganizationalUnitDescendantAccountsAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'parentId': ?parentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptional(
        map['accounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationalUnitDescendantAccountsAccount.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
    );
  }
}
