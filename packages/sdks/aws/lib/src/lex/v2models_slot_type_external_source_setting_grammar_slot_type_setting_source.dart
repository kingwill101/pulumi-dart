// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSettingSource({
  /// KMS key required to decrypt the contents of the grammar, if any.
  required final pulumi.Input<String> kmsKeyArn,

  /// Name of the Amazon S3 bucket that contains the grammar source.
  required final pulumi.Input<String> s3BucketName,

  /// Path to the grammar in the Amazon S3 bucket.
  required final pulumi.Input<String> s3ObjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyArn': kmsKeyArn,
      's3BucketName': s3BucketName,
      's3ObjectKey': s3ObjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3ObjectKey: pulumi.decodeInput(map['s3ObjectKey'], pulumi.decodeString),
    );
  }
}
