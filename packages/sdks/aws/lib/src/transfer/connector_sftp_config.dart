// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorSftpConfig({
  /// List of public portion of the host key, or keys, that are used to authenticate the user to the external server to which you are connecting.(https://docs.aws.amazon.com/transfer/latest/userguide/API_SftpConnectorConfig.html)
  final pulumi.Input<List<String>?>? trustedHostKeys,

  /// Identifier for the secret (in AWS Secrets Manager) that contains the SFTP user's private key, password, or both. The identifier can be either the ARN or the name of the secret.
  final pulumi.Input<String?>? userSecretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trustedHostKeys': ?trustedHostKeys,
      'userSecretId': ?userSecretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trustedHostKeys: pulumi.decodeOptionalInput(
        map['trustedHostKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userSecretId: pulumi.decodeOptionalInput(
        map['userSecretId'],
        pulumi.decodeString,
      ),
    );
  }
}
