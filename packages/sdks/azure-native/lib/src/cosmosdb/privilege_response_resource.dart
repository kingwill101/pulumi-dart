// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Azure Cosmos DB Mongo DB Resource.
class const PrivilegeResponseResource({
  /// The collection name the role is applied.
  final pulumi.Input<String?>? collection,

  /// The database name the role is applied.
  final pulumi.Input<String?>? db,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'collection': ?collection, 'db': ?db};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeOptionalInput(
        map['collection'],
        pulumi.decodeString,
      ),
      db: pulumi.decodeOptionalInput(map['db'], pulumi.decodeString),
    );
  }
}
