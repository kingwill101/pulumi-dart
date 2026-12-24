// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsConnectionPasswordEncryption({
  /// KMS key ARN that is used to encrypt the connection password. If connection password protection is enabled, the caller of CreateConnection and UpdateConnection needs at least `kms:Encrypt` permission on the specified AWS KMS key, to encrypt passwords before storing them in the Data Catalog.
  final pulumi.Input<String?>? awsKmsKeyId,

  /// When set to `true`, passwords remain encrypted in the responses of GetConnection and GetConnections. This encryption takes effect independently of the catalog encryption.
  required final pulumi.Input<bool> returnConnectionPasswordEncrypted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsKmsKeyId': ?awsKmsKeyId,
      'returnConnectionPasswordEncrypted': returnConnectionPasswordEncrypted,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsKmsKeyId: pulumi.decodeOptionalInput(
        map['awsKmsKeyId'],
        pulumi.decodeString,
      ),
      returnConnectionPasswordEncrypted: pulumi.decodeInput(
        map['returnConnectionPasswordEncrypted'],
        pulumi.decodeBool,
      ),
    );
  }
}
