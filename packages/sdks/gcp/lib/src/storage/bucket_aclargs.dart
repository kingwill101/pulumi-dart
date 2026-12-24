// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_bucket_acl_bucket_aclargs_doc}
/// The set of arguments for BucketACL.
/// {@endtemplate}
/// {@macro pulumi_storage_bucket_acl_bucket_aclargs_doc}
class const BucketACLArgs({
  /// The name of the bucket it applies to.
  ///
  /// - - -
  required final pulumi.Input<String> bucket,

  /// Configure this ACL to be the default ACL.
  final pulumi.Input<String?>? defaultAcl,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The [canned GCS ACL](https://cloud.google.com/storage/docs/access-control/lists#predefined-acl) to apply. Must be set if `roleEntity` is not.
  final pulumi.Input<String?>? predefinedAcl,

  /// List of role/entity pairs in the form `ROLE:entity`. See [GCS Bucket ACL documentation](https://cloud.google.com/storage/docs/json_api/v1/bucketAccessControls)  for more details. Must be set if `predefinedAcl` is not.
  final pulumi.Input<List<String>?>? roleEntities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'defaultAcl': ?defaultAcl,
      'deletionPolicy': ?deletionPolicy,
      'predefinedAcl': ?predefinedAcl,
      'roleEntities': ?roleEntities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      defaultAcl: pulumi.decodeOptionalInput(
        map['defaultAcl'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      predefinedAcl: pulumi.decodeOptionalInput(
        map['predefinedAcl'],
        pulumi.decodeString,
      ),
      roleEntities: pulumi.decodeOptionalInput(
        map['roleEntities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
