// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_get_bucket_access_control_args_doc}
/// Arguments for getBucketAccessControl.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_get_bucket_access_control_args_doc}
class const GetBucketAccessControlArgs({
  required final pulumi.Input<String> bucket,
  required final pulumi.Input<String> entity,
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'entity': entity,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      entity: pulumi.decodeInput(map['entity'], pulumi.decodeString),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
