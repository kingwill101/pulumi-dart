// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationServerlessConfigurationAuthConfiguration({
  /// Type of authentication to use. Valid values: `IAM`, `USERNAME_PASSWORD`.
  required final pulumi.Input<String> type,

  /// ARN of a Secrets Manager secret for authentication.
  final pulumi.Input<String?>? usernamePasswordSecretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'usernamePasswordSecretArn': ?usernamePasswordSecretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usernamePasswordSecretArn: pulumi.decodeOptionalInput(
        map['usernamePasswordSecretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
