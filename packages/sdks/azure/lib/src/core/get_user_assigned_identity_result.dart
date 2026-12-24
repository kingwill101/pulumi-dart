// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUserAssignedIdentity.
class const GetUserAssignedIdentityResult({
  /// The Client ID of the User Assigned Identity.
  final String? clientId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The isolation scope for the User Assigned Identity.
  final String? isolationScope,

  /// The Azure location where the User Assigned Identity exists.
  final String? location,
  final String? name,

  /// The Service Principal ID of the User Assigned Identity.
  final String? principalId,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the User Assigned Identity.
  final Map<String, String>? tags,

  /// The Tenant ID of the User Assigned Identity.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'id': ?id,
      'isolationScope': ?isolationScope,
      'location': ?location,
      'name': ?name,
      'principalId': ?principalId,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isolationScope: pulumi.decodeOptional(
        map['isolationScope'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
