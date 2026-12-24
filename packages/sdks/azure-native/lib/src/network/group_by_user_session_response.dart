// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_by_variable_response.dart';

/// Define user session identifier group by clauses.
class const GroupByUserSessionResponse({
  /// List of group by clause variables.
  required final pulumi.Input<List<GroupByVariableResponse>> groupByVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupByVariables':
          pulumi.Input.mapInputValue<
            List<GroupByVariableResponse>,
            List<Map<String, dynamic>>
          >(
            groupByVariables,
            (value) =>
                pulumi.Input.encodeList<
                  GroupByVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupByVariables: pulumi.decodeInput(
        map['groupByVariables'],
        (value) =>
            pulumi.decodeObjectList(value, GroupByVariableResponse.fromMap),
      ),
    );
  }
}
