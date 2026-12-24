// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProjectServiceAccount.
class const GetProjectServiceAccountResult({
  /// The email address of the service account. This value is
  /// often used to refer to the service account in order to grant IAM permissions.
  final String? accountEmail,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Access Approval service account resource name. Format is "projects/{project_id}/serviceAccount".
  final String? name,
  final String? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountEmail': ?accountEmail,
      'id': ?id,
      'name': ?name,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountEmail: pulumi.decodeOptional(
        map['accountEmail'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
    );
  }
}
