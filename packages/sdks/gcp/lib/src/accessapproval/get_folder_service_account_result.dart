// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFolderServiceAccount.
class const GetFolderServiceAccountResult({
  /// The email address of the service account. This value is
  /// often used to refer to the service account in order to grant IAM permissions.
  final String? accountEmail,
  final String? folderId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Access Approval service account resource name. Format is "folders/{folder_id}/serviceAccount".
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountEmail': ?accountEmail,
      'folderId': ?folderId,
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountEmail: pulumi.decodeOptional(
        map['accountEmail'],
        pulumi.decodeString,
      ),
      folderId: pulumi.decodeOptional(map['folderId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
