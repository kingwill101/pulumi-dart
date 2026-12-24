// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MongoRoleDefinitionPrivilegeResource({
  /// The name of the Mongo DB Collection that the Role Definition is applied.
  final pulumi.Input<String?>? collectionName,

  /// The name of the Mongo DB that the Role Definition is applied.
  final pulumi.Input<String?>? dbName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionName': ?collectionName,
      'dbName': ?dbName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionName: pulumi.decodeOptionalInput(
        map['collectionName'],
        pulumi.decodeString,
      ),
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
    );
  }
}
