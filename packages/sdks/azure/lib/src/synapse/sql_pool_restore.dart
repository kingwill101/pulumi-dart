// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SqlPoolRestore({
  /// Specifies the Snapshot time to restore formatted as an RFC3339 date string. Changing this forces a new Synapse SQL Pool to be created.
  required final pulumi.Input<String> pointInTime,

  /// The ID of the Synapse SQL Pool or SQL Database which is to restore. Changing this forces a new Synapse SQL Pool to be created.
  required final pulumi.Input<String> sourceDatabaseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pointInTime': pointInTime,
      'sourceDatabaseId': sourceDatabaseId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pointInTime: pulumi.decodeInput(map['pointInTime'], pulumi.decodeString),
      sourceDatabaseId: pulumi.decodeInput(
        map['sourceDatabaseId'],
        pulumi.decodeString,
      ),
    );
  }
}
