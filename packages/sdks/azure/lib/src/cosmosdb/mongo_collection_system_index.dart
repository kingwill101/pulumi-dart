// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MongoCollectionSystemIndex({
  /// The list of system keys which are not settable for each Cosmos DB Mongo Collection.
  final pulumi.Input<List<String>?>? keys,

  /// Identifies whether the table contains no duplicate values.
  final pulumi.Input<bool?>? unique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keys': ?keys, 'unique': ?unique};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      unique: pulumi.decodeOptionalInput(map['unique'], pulumi.decodeBool),
    );
  }
}
