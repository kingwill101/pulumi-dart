// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyAssociationComputeBeta({
  /// The resource that the security policy is attached to.
  final pulumi.Input<String?>? attachmentId,

  /// The name for an association.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attachmentId': ?attachmentId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
