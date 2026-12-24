// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The unique key on that enforces uniqueness constraint on documents in the collection in the Azure Cosmos DB service.
class const UniqueKeyResponse({
  /// List of paths must be unique for each document in the Azure Cosmos DB service
  final pulumi.Input<List<String>?>? paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'paths': ?paths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
