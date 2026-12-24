// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_variable_value_column_value_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVariableValueAtManagementGroup.
class const GetVariableValueAtManagementGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ID of the variable.
  final String? id,

  /// The name of the variable.
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource (Microsoft.Authorization/variables/values).
  final String? type,

  /// Variable value column value array.
  final List<PolicyVariableValueColumnValueResponse>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'values': ?switch (values) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PolicyVariableValueColumnValueResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      values: pulumi.decodeOptional(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyVariableValueColumnValueResponse.fromMap,
        ),
      ),
    );
  }
}
