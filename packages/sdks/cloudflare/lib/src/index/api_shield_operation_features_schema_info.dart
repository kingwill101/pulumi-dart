// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_features_schema_info_active_schema.dart';

class const ApiShieldOperationFeaturesSchemaInfo({
  /// Schema active on endpoint.
  final pulumi.Input<ApiShieldOperationFeaturesSchemaInfoActiveSchema?>?
  activeSchema,

  /// Action taken on requests failing validation.
  /// Available values: "none", "log", "block".
  final pulumi.Input<String?>? mitigationAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeSchema':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesSchemaInfoActiveSchema,
            Map<String, dynamic>
          >(activeSchema, (value) => value.toMap()),
      'mitigationAction': ?mitigationAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeSchema: pulumi.decodeOptionalObjectInput(
        map['activeSchema'],
        ApiShieldOperationFeaturesSchemaInfoActiveSchema.fromMap,
      ),
      mitigationAction: pulumi.decodeOptionalInput(
        map['mitigationAction'],
        pulumi.decodeString,
      ),
    );
  }
}
