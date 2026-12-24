// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Optional] The primary key of the table.
class const TableConstraintsPrimaryKeyResponse({
  required final pulumi.Input<List<String>> columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'columns': columns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
