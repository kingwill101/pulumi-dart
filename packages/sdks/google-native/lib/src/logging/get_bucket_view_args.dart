// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_bucket_view_args_doc}
/// Arguments for getBucketView.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_bucket_view_args_doc}
class const GetBucketViewArgs({
  required final pulumi.Input<String> bucketId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> viewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': bucketId,
      'location': location,
      'project': ?project,
      'viewId': viewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      viewId: pulumi.decodeInput(map['viewId'], pulumi.decodeString),
    );
  }
}
