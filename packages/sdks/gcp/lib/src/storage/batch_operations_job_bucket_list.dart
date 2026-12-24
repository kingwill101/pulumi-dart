// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_operations_job_bucket_list_buckets.dart';

class const BatchOperationsJobBucketList({
  /// List of buckets and their objects to be transformed.
  /// Structure is documented below.
  required final pulumi.Input<BatchOperationsJobBucketListBuckets> buckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buckets':
          pulumi.Input.mapInputValue<
            BatchOperationsJobBucketListBuckets,
            Map<String, dynamic>
          >(buckets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buckets: pulumi.decodeObjectInput(
        map['buckets'],
        BatchOperationsJobBucketListBuckets.fromMap,
      ),
    );
  }
}
