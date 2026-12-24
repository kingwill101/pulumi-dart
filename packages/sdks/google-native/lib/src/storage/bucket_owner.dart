// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The owner of the bucket. This is always the project team's owner group.
class const BucketOwner({
  /// The entity, in the form project-owner-projectId.
  final pulumi.Input<String?>? entity,

  /// The ID for the entity.
  final pulumi.Input<String?>? entityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entity': ?entity, 'entityId': ?entityId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entity: pulumi.decodeOptionalInput(map['entity'], pulumi.decodeString),
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
    );
  }
}
