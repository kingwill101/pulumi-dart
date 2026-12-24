import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreApiKeyCredentialProviderApiKeySecretArn({
  /// ARN of the secret in AWS Secrets Manager.
  required final pulumi.Input<String> secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretArn': secretArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
    );
  }
}
