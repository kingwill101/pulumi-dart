// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogTablePartitionIndex({
  /// Name of the partition index.
  required final pulumi.Input<String> indexName,

  /// Status of the partition index.
  required final pulumi.Input<String> indexStatus,

  /// Keys for the partition index.
  required final pulumi.Input<List<String>> keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexName': indexName,
      'indexStatus': indexStatus,
      'keys': keys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
      indexStatus: pulumi.decodeInput(map['indexStatus'], pulumi.decodeString),
      keys: pulumi.decodeInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
