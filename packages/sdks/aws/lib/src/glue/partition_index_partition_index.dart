// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PartitionIndexPartitionIndex({
  /// Name of the partition index.
  final pulumi.Input<String?>? indexName,

  /// Status of the partition index.
  final pulumi.Input<String?>? indexStatus,

  /// Keys for the partition index.
  final pulumi.Input<List<String>?>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexName': ?indexName,
      'indexStatus': ?indexStatus,
      'keys': ?keys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexName: pulumi.decodeOptionalInput(
        map['indexName'],
        pulumi.decodeString,
      ),
      indexStatus: pulumi.decodeOptionalInput(
        map['indexStatus'],
        pulumi.decodeString,
      ),
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
