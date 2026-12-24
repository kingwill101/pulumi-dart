// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProjectServiceAccount.
class const GetProjectServiceAccountResult({
  /// The email address of the service account. This value is often used to refer to the service account
  /// in order to grant IAM permissions.
  final String? emailAddress,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Identity of the service account in the form `serviceAccount:{email_address}`. This value is often used to refer to the service account in order to grant IAM permissions.
  final String? member,
  final String? project,
  final String? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailAddress': ?emailAddress,
      'id': ?id,
      'member': ?member,
      'project': ?project,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAddress: pulumi.decodeOptional(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      member: pulumi.decodeOptional(map['member'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      userProject: pulumi.decodeOptional(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
