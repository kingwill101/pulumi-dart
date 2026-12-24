// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedFolderIamPolicy.
class const GetManagedFolderIamPolicyResult({
  final String? bucket,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managedFolder,
  final String? policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'etag': ?etag,
      'id': ?id,
      'managedFolder': ?managedFolder,
      'policyData': ?policyData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedFolder: pulumi.decodeOptional(
        map['managedFolder'],
        pulumi.decodeString,
      ),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
    );
  }
}
