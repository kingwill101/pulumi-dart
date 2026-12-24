// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inventory_destination_bucket.dart';

class const InventoryDestination({
  /// S3 bucket configuration where inventory results are published. See `bucket` Block below.
  required final pulumi.Input<InventoryDestinationBucket> bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket':
          pulumi.Input.mapInputValue<
            InventoryDestinationBucket,
            Map<String, dynamic>
          >(bucket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeObjectInput(
        map['bucket'],
        InventoryDestinationBucket.fromMap,
      ),
    );
  }
}
