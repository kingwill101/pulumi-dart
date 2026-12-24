// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTablesTable({
  /// User-provided table labels, in key/value pairs.
  required final pulumi.Input<Map<String, String>> labels,

  /// The name of the table.
  required final pulumi.Input<String> tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': labels, 'tableId': tableId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
    );
  }
}
