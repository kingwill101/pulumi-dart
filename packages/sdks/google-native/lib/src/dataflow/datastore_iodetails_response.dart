// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a Datastore connector used by the job.
class const DatastoreIODetailsResponse({
  /// Namespace used in the connection.
  required final pulumi.Input<String> namespace,

  /// ProjectId accessed in the connection.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespace': namespace, 'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
