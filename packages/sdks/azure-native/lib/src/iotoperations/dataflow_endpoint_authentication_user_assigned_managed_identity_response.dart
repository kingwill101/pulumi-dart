// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataflowEndpoint Authentication UserAssignedManagedIdentity properties
class const DataflowEndpointAuthenticationUserAssignedManagedIdentityResponse({
  /// Client ID for the user-assigned managed identity.
  required final pulumi.Input<String> clientId,

  /// Resource identifier (application ID URI) of the resource, affixed with the .default suffix.
  final pulumi.Input<String?>? scope,

  /// Tenant ID.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'scope': ?scope,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
