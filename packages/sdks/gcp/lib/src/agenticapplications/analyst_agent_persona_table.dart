// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_table_column.dart';

class const AnalystAgentPersonaTable({
  /// The columns in the table.
  final pulumi.Input<List<AnalystAgentPersonaTableColumn>?>? columns,

  /// The description of the table.
  final pulumi.Input<String?>? description,

  /// Identifier. The resource name of the analyst agent persona.
  /// Format:
  /// projects/{project}/locations/{location}/analystAgentPersonas/{analyst_agent_persona}
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalystAgentPersonaTableColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  AnalystAgentPersonaTableColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalystAgentPersonaTableColumn.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
