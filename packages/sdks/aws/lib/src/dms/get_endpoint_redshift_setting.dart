// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointRedshiftSetting({
  required final pulumi.Input<String> bucketFolder,
  required final pulumi.Input<String> bucketName,
  required final pulumi.Input<String> encryptionMode,
  required final pulumi.Input<String> serverSideEncryptionKmsKeyId,
  required final pulumi.Input<String> serviceAccessRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketFolder': bucketFolder,
      'bucketName': bucketName,
      'encryptionMode': encryptionMode,
      'serverSideEncryptionKmsKeyId': serverSideEncryptionKmsKeyId,
      'serviceAccessRoleArn': serviceAccessRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketFolder: pulumi.decodeInput(
        map['bucketFolder'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      encryptionMode: pulumi.decodeInput(
        map['encryptionMode'],
        pulumi.decodeString,
      ),
      serverSideEncryptionKmsKeyId: pulumi.decodeInput(
        map['serverSideEncryptionKmsKeyId'],
        pulumi.decodeString,
      ),
      serviceAccessRoleArn: pulumi.decodeInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
