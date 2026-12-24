// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CassandraViewGetPropertiesResponseResource({
  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// Name of the Cosmos DB Cassandra view
  required final pulumi.Input<String> id,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,

  /// View Definition of the Cosmos DB Cassandra view
  required final pulumi.Input<String> viewDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': id,
      'rid': rid,
      'ts': ts,
      'viewDefinition': viewDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      rid: pulumi.decodeInput(map['rid'], pulumi.decodeString),
      ts: pulumi.decodeInput(map['ts'], pulumi.decodeNumber),
      viewDefinition: pulumi.decodeInput(
        map['viewDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
