// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfigClientSecretConfig({
  /// JSON key used to extract the client secret value from the Secrets Manager secret.
  required final pulumi.Input<String> jsonKey,

  /// ID of the AWS Secrets Manager secret that stores the client secret value.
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
