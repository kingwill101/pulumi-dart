// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cosmos DB Cassandra view resource object
class const CassandraViewResource({
  /// Name of the Cosmos DB Cassandra view
  required final pulumi.Input<String> id,

  /// View Definition of the Cosmos DB Cassandra view
  required final pulumi.Input<String> viewDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'viewDefinition': viewDefinition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      viewDefinition: pulumi.decodeInput(
        map['viewDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
