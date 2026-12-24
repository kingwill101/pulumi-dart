// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessPolicy.
class const GetAccessPolicyResult({
  /// the certificate permissions for the access policy
  final List<String>? certificatePermissions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// the key permissions for the access policy
  final List<String>? keyPermissions,
  final String? name,

  /// the secret permissions for the access policy
  final List<String>? secretPermissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePermissions': ?certificatePermissions,
      'id': ?id,
      'keyPermissions': ?keyPermissions,
      'name': ?name,
      'secretPermissions': ?secretPermissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePermissions: pulumi.decodeOptional(
        map['certificatePermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyPermissions: pulumi.decodeOptional(
        map['keyPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secretPermissions: pulumi.decodeOptional(
        map['secretPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
