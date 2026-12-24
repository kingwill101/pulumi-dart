// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_restorable_database_accounts_get_restorable_database_accounts_args_doc}
/// Arguments for getRestorableDatabaseAccounts.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_restorable_database_accounts_get_restorable_database_accounts_args_doc}
class const GetRestorableDatabaseAccountsArgs({
  /// The location where the Cosmos DB Database Account.
  required final pulumi.Input<String> location,

  /// The name of this Cosmos DB Database Account.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
