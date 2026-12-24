// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_bucket_object_contents_get_bucket_object_contents_args_doc}
/// Arguments for getBucketObjectContents.
/// {@endtemplate}
/// {@macro pulumi_storage_get_bucket_object_contents_get_bucket_object_contents_args_doc}
class const GetBucketObjectContentsArgs({
  /// The name of the containing bucket.
  required final pulumi.Input<String> bucket,

  /// A glob pattern used to filter results (for example, `foo*bar`).
  final pulumi.Input<String?>? matchGlob,

  /// Filter results to include only objects whose names begin with this prefix.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'matchGlob': ?matchGlob,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      matchGlob: pulumi.decodeOptionalInput(
        map['matchGlob'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
