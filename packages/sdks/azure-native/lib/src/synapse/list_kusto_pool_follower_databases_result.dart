// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'follower_database_definition_response.dart';

/// Result data returned by listKustoPoolFollowerDatabases.
class const ListKustoPoolFollowerDatabasesResult({
  /// The list of follower database result.
  final List<FollowerDatabaseDefinitionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FollowerDatabaseDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          FollowerDatabaseDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
