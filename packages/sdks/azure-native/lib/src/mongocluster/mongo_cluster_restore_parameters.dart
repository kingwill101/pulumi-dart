// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters used for restore operations
class const MongoClusterRestoreParameters({
  /// UTC point in time to restore a mongo cluster
  final pulumi.Input<String?>? pointInTimeUTC,

  /// Resource ID to locate the source cluster to restore
  final pulumi.Input<String?>? sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pointInTimeUTC': ?pointInTimeUTC,
      'sourceResourceId': ?sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pointInTimeUTC: pulumi.decodeOptionalInput(
        map['pointInTimeUTC'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
