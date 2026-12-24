// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreApiKeyCredentialProviderApiKeySecretConfig({
  /// JSON key used to extract the secret value from the AWS Secrets Manager secret.
  required final pulumi.Input<String> jsonKey,

  /// ID of the AWS Secrets Manager secret that stores the secret value.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jsonKey': jsonKey, 'secretId': secretId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonKey: pulumi.decodeInput(map['jsonKey'], pulumi.decodeString),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}
