// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextExampleQueryParameter({
  /// Required. The data type of the parameter, e.g. "STRING", "INT64", "DATE".
  required final pulumi.Input<String> dataType,

  /// Optional. The description of the parameter that can be used by the LLM to extract the parameter value from the user question.
  final pulumi.Input<String?>? description,

  /// Required. The name of the parameter reference in the SQL query.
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
