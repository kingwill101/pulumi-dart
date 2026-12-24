// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a managed identity
class const IdentityPropertiesResponse({
  /// The client secret URL of the identity.
  final pulumi.Input<String?>? clientSecretUrl,

  /// The principal id of resource identity.
  final pulumi.Input<String?>? principalId,

  /// The tenant identifier of resource.
  final pulumi.Input<String?>? tenantId,

  /// Managed identity.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSecretUrl': ?clientSecretUrl,
      'principalId': ?principalId,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSecretUrl: pulumi.decodeOptionalInput(
        map['clientSecretUrl'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
