// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_bucket_object_content_get_bucket_object_content_args_doc}
/// Arguments for getBucketObjectContent.
/// {@endtemplate}
/// {@macro pulumi_storage_get_bucket_object_content_get_bucket_object_content_args_doc}
class const GetBucketObjectContentArgs({
  /// The name of the containing bucket.
  required final pulumi.Input<String> bucket,

  /// (Computed) The content of the object.
  final pulumi.Input<String?>? content,

  /// The name of the object.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'content': ?content,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
