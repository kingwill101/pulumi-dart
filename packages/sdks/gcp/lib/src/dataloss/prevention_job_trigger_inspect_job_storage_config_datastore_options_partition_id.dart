// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionJobTriggerInspectJobStorageConfigDatastoreOptionsPartitionId({
  /// If not empty, the ID of the namespace to which the entities belong.
  final pulumi.Input<String?>? namespaceId,

  /// The ID of the project to which the entities belong.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceId': ?namespaceId,
      'projectId': projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
