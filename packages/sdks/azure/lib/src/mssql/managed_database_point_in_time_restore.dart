// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDatabasePointInTimeRestore({
  /// The point in time for the restore from `sourceDatabaseId`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> restorePointInTime,

  /// The source database id that will be used to restore from. Changing this forces a new resource to be created.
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
