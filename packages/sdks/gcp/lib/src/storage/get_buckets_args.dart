// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_buckets_get_buckets_args_doc}
/// Arguments for getBuckets.
/// {@endtemplate}
/// {@macro pulumi_storage_get_buckets_get_buckets_args_doc}
class const GetBucketsArgs({
  /// Filter results to buckets whose names begin with this prefix.
  final pulumi.Input<String?>? prefix,

  /// The ID of the project. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefix': ?prefix, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
