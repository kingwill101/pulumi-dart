// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityConfigurationEncryptionConfigurationJobBookmarksEncryption({
  /// Encryption mode to use for job bookmarks data. Valid values: `CSE-KMS`, `DISABLED`. Default value: `DISABLED`.
  final pulumi.Input<String?>? jobBookmarksEncryptionMode,

  /// ARN of the KMS key to be used to encrypt the data.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobBookmarksEncryptionMode': ?jobBookmarksEncryptionMode,
      'kmsKeyArn': ?kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobBookmarksEncryptionMode: pulumi.decodeOptionalInput(
        map['jobBookmarksEncryptionMode'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
