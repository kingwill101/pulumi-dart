// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters used for replica operations.
class const MongoClusterReplicaParameters({
  /// The location of the source cluster
  required final pulumi.Input<String> sourceLocation,

  /// The id of the replication source cluster.
  required final pulumi.Input<String> sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceLocation': sourceLocation,
      'sourceResourceId': sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceLocation: pulumi.decodeInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
