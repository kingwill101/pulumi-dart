// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_operations_job_bucket_list_buckets_manifest.dart';
import 'batch_operations_job_bucket_list_buckets_prefix_list.dart';

class const BatchOperationsJobBucketListBuckets({
  /// Bucket name for the objects to be transformed.
  required final pulumi.Input<String> bucket,

  /// contain the manifest source file that is a CSV file in a Google Cloud Storage bucket.
  /// Structure is documented below.
  final pulumi.Input<BatchOperationsJobBucketListBucketsManifest?>? manifest,

  /// Specifies objects matching a prefix set.
  /// Structure is documented below.
  final pulumi.Input<BatchOperationsJobBucketListBucketsPrefixList?>?
  prefixList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'manifest':
          ?pulumi.Input.mapOptionalInputValue<
            BatchOperationsJobBucketListBucketsManifest,
            Map<String, dynamic>
          >(manifest, (value) => value.toMap()),
      'prefixList':
          ?pulumi.Input.mapOptionalInputValue<
            BatchOperationsJobBucketListBucketsPrefixList,
            Map<String, dynamic>
          >(prefixList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      manifest: pulumi.decodeOptionalObjectInput(
        map['manifest'],
        BatchOperationsJobBucketListBucketsManifest.fromMap,
      ),
      prefixList: pulumi.decodeOptionalObjectInput(
        map['prefixList'],
        BatchOperationsJobBucketListBucketsPrefixList.fromMap,
      ),
    );
  }
}
