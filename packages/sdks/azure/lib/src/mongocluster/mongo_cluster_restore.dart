// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MongoClusterRestore({
  /// The point in time (in UTC) to restore from, in ISO 8601 format (e.g., `2024-01-01T00:00:00Z`). Changing this forces a new resource to be created.
  required final pulumi.Input<String> pointInTimeUtc,

  /// The ID of the source MongoDB Cluster to restore from. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pointInTimeUtc': pointInTimeUtc,
      'sourceId': sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pointInTimeUtc: pulumi.decodeInput(
        map['pointInTimeUtc'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
    );
  }
}
