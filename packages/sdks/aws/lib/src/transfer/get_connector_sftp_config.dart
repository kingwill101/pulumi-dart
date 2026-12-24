// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectorSftpConfig({
  /// List of the public portions of the host keys that are used to identify the servers the connector is connected to.
  required final pulumi.Input<List<String>> trustedHostKeys,

  /// Identifier for the secret in AWS Secrets Manager that contains the SFTP user's private key, and/or password.
  required final pulumi.Input<String> userSecretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trustedHostKeys': trustedHostKeys,
      'userSecretId': userSecretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trustedHostKeys: pulumi.decodeInput(
        map['trustedHostKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userSecretId: pulumi.decodeInput(
        map['userSecretId'],
        pulumi.decodeString,
      ),
    );
  }
}
