// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IngestionDestinationDestinationConfigurationAuditLogDestinationS3Bucket({
  /// Name of the Amazon S3 bucket.
  required final pulumi.Input<String> bucketName,

  /// Object key to use.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketName': bucketName, 'prefix': ?prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
