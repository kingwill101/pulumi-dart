// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterRestoreContinuousBackupSource({
  /// The name of the source cluster that this cluster is restored from.
  required final pulumi.Input<String> cluster,

  /// The point in time that this cluster is restored to, in RFC 3339 format.
  required final pulumi.Input<String> pointInTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cluster': cluster, 'pointInTime': pointInTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      pointInTime: pulumi.decodeInput(map['pointInTime'], pulumi.decodeString),
    );
  }
}
