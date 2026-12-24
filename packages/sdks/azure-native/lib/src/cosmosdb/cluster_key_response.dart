// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cosmos DB Cassandra table cluster key
class const ClusterKeyResponse({
  /// Name of the Cosmos DB Cassandra table cluster key
  final pulumi.Input<String?>? name,

  /// Order of the Cosmos DB Cassandra table cluster key, only support "Asc" and "Desc"
  final pulumi.Input<String?>? orderBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'orderBy': ?orderBy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
    );
  }
}
