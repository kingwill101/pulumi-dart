// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextCuratedQuery({
  /// Example natural language query.
  required final pulumi.Input<String> naturalLanguage,

  /// SQL equivalent of `naturalLanguage`.
  required final pulumi.Input<String> sql,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'naturalLanguage': naturalLanguage, 'sql': sql};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      naturalLanguage: pulumi.decodeInput(
        map['naturalLanguage'],
        pulumi.decodeString,
      ),
      sql: pulumi.decodeInput(map['sql'], pulumi.decodeString),
    );
  }
}
