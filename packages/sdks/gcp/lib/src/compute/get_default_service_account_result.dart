// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDefaultServiceAccount.
class const GetDefaultServiceAccountResult({
  /// The display name for the service account.
  final String? displayName,

  /// Email address of the default service account used by VMs running in this project
  final String? email,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Identity of the service account in the form `serviceAccount:{email}`. This value is often used to refer to the service account in order to grant IAM permissions.
  final String? member,

  /// The fully-qualified name of the service account.
  final String? name,
  final String? project,

  /// The unique id of the service account.
  final String? uniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'email': ?email,
      'id': ?id,
      'member': ?member,
      'name': ?name,
      'project': ?project,
      'uniqueId': ?uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      member: pulumi.decodeOptional(map['member'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
    );
  }
}
