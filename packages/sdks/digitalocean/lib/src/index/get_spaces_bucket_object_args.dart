// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_spaces_bucket_object_get_spaces_bucket_object_args_doc}
/// Arguments for getSpacesBucketObject.
/// {@endtemplate}
/// {@macro pulumi_index_get_spaces_bucket_object_get_spaces_bucket_object_args_doc}
class const GetSpacesBucketObjectArgs({
  /// The name of the bucket to read the object from.
  required final pulumi.Input<String> bucket,

  /// The full path to the object inside the bucket
  required final pulumi.Input<String> key,
  final pulumi.Input<String?>? range,

  /// The slug of the region where the bucket is stored.
  required final pulumi.Input<String> region,

  /// Specific version ID of the object returned (defaults to latest version)
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'key': key,
      'range': ?range,
      'region': region,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      range: pulumi.decodeOptionalInput(map['range'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
