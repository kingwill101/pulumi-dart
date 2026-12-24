// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextTableColumn({
  /// Description of the column that helps the query engine understand the contents of the column.
  final pulumi.Input<String?>? description,

  /// Whether to include or exclude the column during query generation. Valid values `INCLUDE`, `EXCLUDE`.
  final pulumi.Input<String?>? inclusion,

  /// Name of the column for which the other fields in this object apply.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'inclusion': ?inclusion,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inclusion: pulumi.decodeOptionalInput(
        map['inclusion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
