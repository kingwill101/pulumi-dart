// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceClaimConsumerReference contains enough information to let you locate the consumer of a ResourceClaim. The user must be a resource in the same namespace as the ResourceClaim.
class const ResourceClaimConsumerReferenceResourceK8sIoV1alpha3({
  /// APIGroup is the group for the resource being referenced. It is empty for the core API. This matches the group in the APIVersion that is used when creating the resources.
  final pulumi.Input<String?>? apiGroup,

  /// Name is the name of resource being referenced.
  required final pulumi.Input<String> name,

  /// Resource is the type of resource being referenced, for example "pods".
  required final pulumi.Input<String> resource,

  /// UID identifies exactly one incarnation of the resource.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiGroup': ?apiGroup,
      'name': name,
      'resource': resource,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGroup: pulumi.decodeOptionalInput(
        map['apiGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
