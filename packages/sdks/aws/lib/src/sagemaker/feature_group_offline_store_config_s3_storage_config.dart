// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureGroupOfflineStoreConfigS3StorageConfig({
  /// KMS key ID of the key used to encrypt any objects written into the OfflineStore S3 location.
  final pulumi.Input<String?>? kmsKeyId,

  /// The S3 path where offline records are written.
  final pulumi.Input<String?>? resolvedOutputS3Uri,

  /// The S3 URI, or location in Amazon S3, of OfflineStore.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'resolvedOutputS3Uri': ?resolvedOutputS3Uri,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      resolvedOutputS3Uri: pulumi.decodeOptionalInput(
        map['resolvedOutputS3Uri'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
