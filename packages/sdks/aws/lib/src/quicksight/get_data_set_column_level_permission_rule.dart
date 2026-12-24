// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetColumnLevelPermissionRule({
  required final pulumi.Input<List<String>> columnNames,
  required final pulumi.Input<List<String>> principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnNames': columnNames,
      'principals': principals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnNames: pulumi.decodeInput(
        map['columnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principals: pulumi.decodeInput(
        map['principals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
