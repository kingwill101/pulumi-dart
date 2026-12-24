// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDatabasePointInTimeRestore({
  /// The point in time for the restore from `sourceDatabaseId`.
  required final pulumi.Input<String> restorePointInTime,

  /// The source database ID that is used to restore from.
  required final pulumi.Input<String> sourceDatabaseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'restorePointInTime': restorePointInTime,
      'sourceDatabaseId': sourceDatabaseId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restorePointInTime: pulumi.decodeInput(
        map['restorePointInTime'],
        pulumi.decodeString,
      ),
      sourceDatabaseId: pulumi.decodeInput(
        map['sourceDatabaseId'],
        pulumi.decodeString,
      ),
    );
  }
}
