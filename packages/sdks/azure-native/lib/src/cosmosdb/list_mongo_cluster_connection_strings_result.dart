// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_string_response.dart';

/// Result data returned by listMongoClusterConnectionStrings.
class const ListMongoClusterConnectionStringsResult({
  /// An array that contains the connection strings for a mongo cluster.
  final List<ConnectionStringResponse>? connectionStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionStrings': ?switch (connectionStrings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectionStringResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionStrings: pulumi.decodeOptional(
        map['connectionStrings'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectionStringResponse.fromMap),
      ),
    );
  }
}
