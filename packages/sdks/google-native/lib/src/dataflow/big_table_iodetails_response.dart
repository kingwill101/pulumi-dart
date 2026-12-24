// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a Cloud Bigtable connector used by the job.
class const BigTableIODetailsResponse({
  /// InstanceId accessed in the connection.
  required final pulumi.Input<String> instanceId,

  /// ProjectId accessed in the connection.
  required final pulumi.Input<String> project,

  /// TableId accessed in the connection.
  required final pulumi.Input<String> tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'project': project,
      'tableId': tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
    );
  }
}
