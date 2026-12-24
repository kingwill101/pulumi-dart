// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessPolicy.
class const GetAccessPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// An description of the access policy.
  final String? description,

  /// Resource Id
  final String? id,

  /// Resource name
  final String? name,

  /// The objectId of the principal in Azure Active Directory.
  final String? principalObjectId,

  /// The list of roles the principal is assigned on the environment.
  final List<String>? roles,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'principalObjectId': ?principalObjectId,
      'roles': ?roles,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalObjectId: pulumi.decodeOptional(
        map['principalObjectId'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
