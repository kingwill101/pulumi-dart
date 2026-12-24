// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_folder_iam_policy_bindings_item_response.dart';

/// Result data returned by getManagedFolderIamPolicy.
class const GetManagedFolderIamPolicyResult({
  /// An association between a role, which comes with a set of permissions, and members who may assume that role.
  final List<ManagedFolderIamPolicyBindingsItemResponse>? bindings,

  /// HTTP 1.1  Entity tag for the policy.
  final String? etag,

  /// The kind of item this is. For policies, this is always storage#policy. This field is ignored on input.
  final String? kind,

  /// The ID of the resource to which this policy belongs. Will be of the form projects/_/buckets/bucket for buckets, projects/_/buckets/bucket/objects/object for objects, and projects/_/buckets/bucket/managedFolders/managedFolder. A specific generation may be specified by appending #generationNumber to the end of the object name, e.g. projects/_/buckets/my-bucket/objects/data.txt#17. The current generation can be denoted with #0. This field is ignored on input.
  final String? resourceId,

  /// The IAM policy format version.
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindings': ?switch (bindings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagedFolderIamPolicyBindingsItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'kind': ?kind,
      'resourceId': ?resourceId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindings: pulumi.decodeOptional(
        map['bindings'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedFolderIamPolicyBindingsItemResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
