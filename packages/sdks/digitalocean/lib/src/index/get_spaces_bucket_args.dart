// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_spaces_bucket_get_spaces_bucket_args_doc}
/// Arguments for getSpacesBucket.
/// {@endtemplate}
/// {@macro pulumi_index_get_spaces_bucket_get_spaces_bucket_args_doc}
class const GetSpacesBucketArgs({
  /// The name of the Spaces bucket.
  required final pulumi.Input<String> name,

  /// The slug of the region where the bucket is stored.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'region': region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
