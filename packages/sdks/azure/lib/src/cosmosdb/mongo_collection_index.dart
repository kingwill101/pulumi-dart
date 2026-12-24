// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MongoCollectionIndex({
  /// Specifies the list of user settable keys for each Cosmos DB Mongo Collection.
  required final pulumi.Input<List<String>> keys,

  /// Is the index unique or not? Defaults to `false`.
  ///
  /// &gt; **Note:** An index with an "_id" key must be specified.
  final pulumi.Input<bool?>? unique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keys': keys, 'unique': ?unique};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      unique: pulumi.decodeOptionalInput(map['unique'], pulumi.decodeBool),
    );
  }
}
