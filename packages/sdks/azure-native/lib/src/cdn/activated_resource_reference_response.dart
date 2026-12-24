// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to another resource along with its state.
class const ActivatedResourceReferenceResponse({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Whether the resource is active or inactive
  required final pulumi.Input<bool> isActive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'isActive': isActive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isActive: pulumi.decodeInput(map['isActive'], pulumi.decodeBool),
    );
  }
}
