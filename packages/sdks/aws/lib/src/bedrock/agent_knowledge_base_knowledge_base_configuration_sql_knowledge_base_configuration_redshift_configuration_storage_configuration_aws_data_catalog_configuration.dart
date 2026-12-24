// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationAwsDataCatalogConfiguration({
  /// List of names of the tables to use.
  required final pulumi.Input<List<String>> tableNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tableNames': tableNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableNames: pulumi.decodeInput(
        map['tableNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
