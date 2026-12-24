// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a Cloud Bigtable connector used by the job.
class const BigTableIODetails({
  /// InstanceId accessed in the connection.
  final pulumi.Input<String?>? instanceId,

  /// ProjectId accessed in the connection.
  final pulumi.Input<String?>? project,

  /// TableId accessed in the connection.
  final pulumi.Input<String?>? tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': ?instanceId,
      'project': ?project,
      'tableId': ?tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeOptionalInput(map['tableId'], pulumi.decodeString),
    );
  }
}
