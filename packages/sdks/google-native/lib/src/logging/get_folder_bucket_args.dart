// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_folder_bucket_args_doc}
/// Arguments for getFolderBucket.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_folder_bucket_args_doc}
class const GetFolderBucketArgs({
  required final pulumi.Input<String> bucketId,
  required final pulumi.Input<String> folderId,
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': bucketId,
      'folderId': folderId,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
