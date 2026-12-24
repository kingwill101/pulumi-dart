// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetColumnLevelPermissionRule({
  /// Array of column names.
  final pulumi.Input<List<String>?>? columnNames,

  /// Array of ARNs for Amazon QuickSight users or groups.
  final pulumi.Input<List<String>?>? principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnNames': ?columnNames,
      'principals': ?principals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnNames: pulumi.decodeOptionalInput(
        map['columnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
