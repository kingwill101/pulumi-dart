// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_account_connection_string_response.dart';

/// Result data returned by listDatabaseAccountConnectionStrings.
class const ListDatabaseAccountConnectionStringsResult({
  /// An array that contains the connection strings for the Cosmos DB account.
  final List<DatabaseAccountConnectionStringResponse>? connectionStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionStrings': ?switch (connectionStrings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DatabaseAccountConnectionStringResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionStrings: pulumi.decodeOptional(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseAccountConnectionStringResponse.fromMap,
        ),
      ),
    );
  }
}
