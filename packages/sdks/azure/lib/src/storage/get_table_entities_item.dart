// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableEntitiesItem({
  /// Partition Key of the Entity.
  required final pulumi.Input<String> partitionKey,

  /// A map of any additional properties in key-value format.
  required final pulumi.Input<Map<String, String>> properties,

  /// Row Key of the Entity.
  required final pulumi.Input<String> rowKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionKey': partitionKey,
      'properties': properties,
      'rowKey': rowKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionKey: pulumi.decodeInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rowKey: pulumi.decodeInput(map['rowKey'], pulumi.decodeString),
    );
  }
}
