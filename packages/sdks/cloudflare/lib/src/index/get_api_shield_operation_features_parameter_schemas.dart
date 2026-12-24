// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operation_features_parameter_schemas_parameter_schemas.dart';

class const GetApiShieldOperationFeaturesParameterSchemas({
  required final pulumi.Input<String> lastUpdated,

  /// An operation schema object containing a response.
  required final pulumi.Input<
    GetApiShieldOperationFeaturesParameterSchemasParameterSchemas
  >
  parameterSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdated': lastUpdated,
      'parameterSchemas':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesParameterSchemasParameterSchemas,
            Map<String, dynamic>
          >(parameterSchemas, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      parameterSchemas: pulumi.decodeObjectInput(
        map['parameterSchemas'],
        GetApiShieldOperationFeaturesParameterSchemasParameterSchemas.fromMap,
      ),
    );
  }
}
