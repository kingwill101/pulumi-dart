// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_variable_column_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVariableAtManagementGroup.
class const GetVariableAtManagementGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Variable column definitions.
  final List<PolicyVariableColumnResponse>? columns,

  /// The ID of the variable.
  final String? id,

  /// The name of the variable.
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource (Microsoft.Authorization/variables).
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'columns': ?switch (columns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PolicyVariableColumnResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      columns: pulumi.decodeOptional(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyVariableColumnResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
