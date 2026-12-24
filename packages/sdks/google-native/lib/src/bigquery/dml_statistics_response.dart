// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DmlStatisticsResponse({
  /// Number of deleted Rows. populated by DML DELETE, MERGE and TRUNCATE statements.
  required final pulumi.Input<String> deletedRowCount,

  /// Number of inserted Rows. Populated by DML INSERT and MERGE statements.
  required final pulumi.Input<String> insertedRowCount,

  /// Number of updated Rows. Populated by DML UPDATE and MERGE statements.
  required final pulumi.Input<String> updatedRowCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletedRowCount': deletedRowCount,
      'insertedRowCount': insertedRowCount,
      'updatedRowCount': updatedRowCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletedRowCount: pulumi.decodeInput(
        map['deletedRowCount'],
        pulumi.decodeString,
      ),
      insertedRowCount: pulumi.decodeInput(
        map['insertedRowCount'],
        pulumi.decodeString,
      ),
      updatedRowCount: pulumi.decodeInput(
        map['updatedRowCount'],
        pulumi.decodeString,
      ),
    );
  }
}
