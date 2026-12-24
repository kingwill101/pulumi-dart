// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClientConfig.
class const GetClientConfigResult({
  /// The client ID (application ID) linked to the authenticated principal, or the application used for delegated authentication.
  final String? clientId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The object ID of the authenticated principal.
  final String? objectId,

  /// The tenant ID of the authenticated principal.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'id': ?id,
      'objectId': ?objectId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
