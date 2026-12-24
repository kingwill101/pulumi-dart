// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTransferProjectServiceAccount.
class const GetTransferProjectServiceAccountResult({
  /// Email address of the default service account used by Storage Transfer Jobs running in this project.
  final String? email,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Identity of the service account in the form `serviceAccount:{email}`. This value is often used to refer to the service account in order to grant IAM permissions.
  final String? member,
  final String? project,

  /// Unique identifier for the service account.
  final String? subjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'id': ?id,
      'member': ?member,
      'project': ?project,
      'subjectId': ?subjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      member: pulumi.decodeOptional(map['member'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      subjectId: pulumi.decodeOptional(map['subjectId'], pulumi.decodeString),
    );
  }
}
