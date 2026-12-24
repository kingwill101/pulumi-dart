// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed identity profile for the identity binding.
class const IdentityBindingManagedIdentityProfileResponse({
  /// The client ID of the managed identity.
  required final pulumi.Input<String> clientId,

  /// The object ID of the managed identity.
  required final pulumi.Input<String> objectId,

  /// The resource ID of the managed identity.
  required final pulumi.Input<String> resourceId,

  /// The tenant ID of the managed identity.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'objectId': objectId,
      'resourceId': resourceId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
