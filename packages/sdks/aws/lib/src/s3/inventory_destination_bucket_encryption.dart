// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inventory_destination_bucket_encryption_sse_kms.dart';

class const InventoryDestinationBucketEncryption({
  /// Server-side encryption with AWS KMS-managed keys to encrypt the inventory file. See `sseKms` Block below.
  final pulumi.Input<InventoryDestinationBucketEncryptionSseKms?>? sseKms,

  /// Server-side encryption with Amazon S3-managed keys (SSE-S3) to encrypt the inventory file.
  final pulumi.Input<Map<String, dynamic>?>? sseS3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sseKms':
          ?pulumi.Input.mapOptionalInputValue<
            InventoryDestinationBucketEncryptionSseKms,
            Map<String, dynamic>
          >(sseKms, (value) => value.toMap()),
      'sseS3': ?sseS3,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sseKms: pulumi.decodeOptionalObjectInput(
        map['sseKms'],
        InventoryDestinationBucketEncryptionSseKms.fromMap,
      ),
      sseS3: pulumi.decodeOptionalInput(
        map['sseS3'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
