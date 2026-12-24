// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The owner of the object. This will always be the uploader of the object.
class const BucketObjectOwnerResponse({
  /// The entity, in the form user-userId.
  required final pulumi.Input<String> entity,

  /// The ID for the entity.
  required final pulumi.Input<String> entityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entity': entity, 'entityId': entityId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entity: pulumi.decodeInput(map['entity'], pulumi.decodeString),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
    );
  }
}
