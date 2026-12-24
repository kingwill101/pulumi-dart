// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_spaces_bucket_objects_get_spaces_bucket_objects_args_doc}
/// Arguments for getSpacesBucketObjects.
/// {@endtemplate}
/// {@macro pulumi_index_get_spaces_bucket_objects_get_spaces_bucket_objects_args_doc}
class const GetSpacesBucketObjectsArgs({
  /// Lists object keys in this Spaces bucket
  required final pulumi.Input<String> bucket,

  /// A character used to group keys (Default: none)
  final pulumi.Input<String?>? delimiter,

  /// Encodes keys using this method (Default: none; besides none, only "url" can be used)
  final pulumi.Input<String?>? encodingType,

  /// Maximum object keys to return (Default: 1000)
  final pulumi.Input<int?>? maxKeys,

  /// Limits results to object keys with this prefix (Default: none)
  final pulumi.Input<String?>? prefix,

  /// The slug of the region where the bucket is stored.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'delimiter': ?delimiter,
      'encodingType': ?encodingType,
      'maxKeys': ?maxKeys,
      'prefix': ?prefix,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      encodingType: pulumi.decodeOptionalInput(
        map['encodingType'],
        pulumi.decodeString,
      ),
      maxKeys: pulumi.decodeOptionalInput(map['maxKeys'], pulumi.decodeInt),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
