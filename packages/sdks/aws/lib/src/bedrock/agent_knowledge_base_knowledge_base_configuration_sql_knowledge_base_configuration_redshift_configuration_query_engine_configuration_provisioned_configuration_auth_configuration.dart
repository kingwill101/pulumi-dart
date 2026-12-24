// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationProvisionedConfigurationAuthConfiguration({
  /// Database username for authentication to an Amazon Redshift provisioned data warehouse.
  final pulumi.Input<String?>? databaseUser,

  /// Type of authentication to use. Valid values: `IAM`, `USERNAME_PASSWORD`.
  required final pulumi.Input<String> type,

  /// ARN of a Secrets Manager secret for authentication.
  final pulumi.Input<String?>? usernamePasswordSecretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseUser': ?databaseUser,
      'type': type,
      'usernamePasswordSecretArn': ?usernamePasswordSecretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseUser: pulumi.decodeOptionalInput(
        map['databaseUser'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usernamePasswordSecretArn: pulumi.decodeOptionalInput(
        map['usernamePasswordSecretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
