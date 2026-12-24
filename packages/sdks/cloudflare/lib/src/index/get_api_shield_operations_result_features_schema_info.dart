// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operations_result_features_schema_info_active_schema.dart';

class const GetApiShieldOperationsResultFeaturesSchemaInfo({
  /// Schema active on endpoint.
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesSchemaInfoActiveSchema
  >
  activeSchema,

  /// Action taken on requests failing validation.
  /// Available values: "none", "log", "block".
  required final pulumi.Input<String> mitigationAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeSchema':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesSchemaInfoActiveSchema,
            Map<String, dynamic>
          >(activeSchema, (value) => value.toMap()),
      'mitigationAction': mitigationAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeSchema: pulumi.decodeObjectInput(
        map['activeSchema'],
        GetApiShieldOperationsResultFeaturesSchemaInfoActiveSchema.fromMap,
      ),
      mitigationAction: pulumi.decodeInput(
        map['mitigationAction'],
        pulumi.decodeString,
      ),
    );
  }
}
