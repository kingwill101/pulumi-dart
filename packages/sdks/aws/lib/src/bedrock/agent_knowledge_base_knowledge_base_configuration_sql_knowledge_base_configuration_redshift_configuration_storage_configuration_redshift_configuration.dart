// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationRedshiftConfiguration({
  /// Name of the Amazon Redshift database.
  required final pulumi.Input<String> databaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'databaseName': databaseName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
