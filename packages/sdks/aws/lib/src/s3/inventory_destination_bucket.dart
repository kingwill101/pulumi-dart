// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inventory_destination_bucket_encryption.dart';

class const InventoryDestinationBucket({
  /// ID of the account that owns the destination bucket. Recommended to be set to prevent problems if the destination bucket ownership changes.
  final pulumi.Input<String?>? accountId,

  /// Amazon S3 bucket ARN of the destination. Only general purpose buckets are supported.
  required final pulumi.Input<String> bucketArn,

  /// Type of server-side encryption to use to encrypt the inventory. See `encryption` Block below.
  final pulumi.Input<InventoryDestinationBucketEncryption?>? encryption,

  /// Output format of the inventory results. Valid values: `CSV`, [`ORC`](https://orc.apache.org/), [`Parquet`](https://parquet.apache.org/).
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> format,

  /// Prefix that is prepended to all inventory results.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketArn': bucketArn,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            InventoryDestinationBucketEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'format': format,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        InventoryDestinationBucketEncryption.fromMap,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
