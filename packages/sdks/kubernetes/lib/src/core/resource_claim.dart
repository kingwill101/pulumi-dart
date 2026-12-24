// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceClaim references one entry in PodSpec.ResourceClaims.
class const ResourceClaim({
  /// Name must match the name of one entry in pod.spec.resourceClaims of the Pod where this field is used. It makes that resource available inside a container.
  required final pulumi.Input<String> name,

  /// Request is the name chosen for a request in the referenced claim. If empty, everything from the claim is made available, otherwise only the result of this request.
  final pulumi.Input<String?>? request,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'request': ?request};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      request: pulumi.decodeOptionalInput(map['request'], pulumi.decodeString),
    );
  }
}
