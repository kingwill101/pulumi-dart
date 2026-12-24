// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Datastore partition ID. A partition ID identifies a grouping of entities. The grouping is always by project and namespace, however the namespace ID may be empty. A partition ID contains several dimensions: project ID and namespace ID.
class const GooglePrivacyDlpV2PartitionId({
  /// If not empty, the ID of the namespace to which the entities belong.
  final pulumi.Input<String?>? namespaceId,

  /// The ID of the project to which the entities belong.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaceId': ?namespaceId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
