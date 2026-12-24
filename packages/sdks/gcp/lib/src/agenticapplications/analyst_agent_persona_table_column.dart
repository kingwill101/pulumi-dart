// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaTableColumn({
  /// The data type of the column. This should be a GoogleSQL data type.
  /// Parameterized types such as PROTO, ENUM, ARRAY, STRUCT&lt;...&gt;, and
  /// RANGE are not supported.
  required final pulumi.Input<String> dataType,

  /// The description of the column.
  final pulumi.Input<String?>? description,

  /// Identifier. The resource name of the analyst agent persona.
  /// Format:
  /// projects/{project}/locations/{location}/analystAgentPersonas/{analyst_agent_persona}
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'description': ?description,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
