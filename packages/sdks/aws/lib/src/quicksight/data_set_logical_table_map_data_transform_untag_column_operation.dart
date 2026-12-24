// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetLogicalTableMapDataTransformUntagColumnOperation({
  /// Column name.
  required final pulumi.Input<String> columnName,

  /// Column tags to remove from this column.
  required final pulumi.Input<List<String>> tagNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'columnName': columnName, 'tagNames': tagNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      tagNames: pulumi.decodeInput(
        map['tagNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
