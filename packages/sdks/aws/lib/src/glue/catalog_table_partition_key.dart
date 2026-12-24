// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTablePartitionKey({
  /// Free-form text comment.
  final pulumi.Input<String?>? comment,

  /// Name of the Partition Key.
  required final pulumi.Input<String> name,

  /// Map of key-value pairs.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Datatype of data in the Partition Key.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'name': name,
      'parameters': ?parameters,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
