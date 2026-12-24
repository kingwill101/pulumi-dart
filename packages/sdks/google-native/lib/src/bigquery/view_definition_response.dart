// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_defined_function_resource_response.dart';

class const ViewDefinitionResponse({
  /// [Required] A query that BigQuery executes when the view is referenced.
  required final pulumi.Input<String> query,

  /// True if the column names are explicitly specified. For example by using the 'CREATE VIEW v(c1, c2) AS ...' syntax. Can only be set using BigQuery's standard SQL: https://cloud.google.com/bigquery/sql-reference/
  required final pulumi.Input<bool> useExplicitColumnNames,

  /// Specifies whether to use BigQuery's legacy SQL for this view. The default value is true. If set to false, the view will use BigQuery's standard SQL: https://cloud.google.com/bigquery/sql-reference/ Queries and views that reference this view must use the same flag value.
  required final pulumi.Input<bool> useLegacySql,

  /// Describes user-defined function resources used in the query.
  required final pulumi.Input<List<UserDefinedFunctionResourceResponse>>
  userDefinedFunctionResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'query': query,
      'useExplicitColumnNames': useExplicitColumnNames,
      'useLegacySql': useLegacySql,
      'userDefinedFunctionResources':
          pulumi.Input.mapInputValue<
            List<UserDefinedFunctionResourceResponse>,
            List<Map<String, dynamic>>
          >(
            userDefinedFunctionResources,
            (value) =>
                pulumi.Input.encodeList<
                  UserDefinedFunctionResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      useExplicitColumnNames: pulumi.decodeInput(
        map['useExplicitColumnNames'],
        pulumi.decodeBool,
      ),
      useLegacySql: pulumi.decodeInput(map['useLegacySql'], pulumi.decodeBool),
      userDefinedFunctionResources: pulumi.decodeInput(
        map['userDefinedFunctionResources'],
        (value) => pulumi.decodeObjectList(
          value,
          UserDefinedFunctionResourceResponse.fromMap,
        ),
      ),
    );
  }
}
