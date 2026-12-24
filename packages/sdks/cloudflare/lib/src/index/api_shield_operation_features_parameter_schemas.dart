// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_features_parameter_schemas_parameter_schemas.dart';

class const ApiShieldOperationFeaturesParameterSchemas({
  final pulumi.Input<String?>? lastUpdated,

  /// An operation schema object containing a response.
  final pulumi.Input<
    ApiShieldOperationFeaturesParameterSchemasParameterSchemas?
  >?
  parameterSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdated': ?lastUpdated,
      'parameterSchemas':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesParameterSchemasParameterSchemas,
            Map<String, dynamic>
          >(parameterSchemas, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      parameterSchemas: pulumi.decodeOptionalObjectInput(
        map['parameterSchemas'],
        ApiShieldOperationFeaturesParameterSchemasParameterSchemas.fromMap,
      ),
    );
  }
}
