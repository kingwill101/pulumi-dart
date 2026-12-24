// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_principal_response.dart';

/// Result data returned by listDatabasePrincipals.
class const ListDatabasePrincipalsResult({
  /// The list of Kusto database principals.
  final List<DatabasePrincipalResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DatabasePrincipalResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, DatabasePrincipalResponse.fromMap),
      ),
    );
  }
}
