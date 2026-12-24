// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_restorable_database_accounts_account.dart';

/// Result data returned by getRestorableDatabaseAccounts.
class const GetRestorableDatabaseAccountsResult({
  /// One or more `accounts` blocks as defined below.
  final List<GetRestorableDatabaseAccountsAccount>? accounts,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location of the regional Cosmos DB Restorable Database Account.
  final String? location,
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?switch (accounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRestorableDatabaseAccountsAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptional(
        map['accounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRestorableDatabaseAccountsAccount.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
