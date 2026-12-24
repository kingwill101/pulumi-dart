// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cosmos DB MongoDB collection resource object
class const MongoIndexKeysResponse({
  /// List of keys for each MongoDB collection in the Azure Cosmos DB service
  final pulumi.Input<List<String>?>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keys': ?keys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
