// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operation_features_api_routing.dart';
import 'get_api_shield_operation_features_confidence_intervals.dart';
import 'get_api_shield_operation_features_parameter_schemas.dart';
import 'get_api_shield_operation_features_schema_info.dart';
import 'get_api_shield_operation_features_thresholds.dart';

class const GetApiShieldOperationFeatures({
  /// API Routing settings on endpoint.
  required final pulumi.Input<GetApiShieldOperationFeaturesApiRouting>
  apiRouting,
  required final pulumi.Input<GetApiShieldOperationFeaturesConfidenceIntervals>
  confidenceIntervals,
  required final pulumi.Input<GetApiShieldOperationFeaturesParameterSchemas>
  parameterSchemas,
  required final pulumi.Input<GetApiShieldOperationFeaturesSchemaInfo>
  schemaInfo,
  required final pulumi.Input<GetApiShieldOperationFeaturesThresholds>
  thresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiRouting':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesApiRouting,
            Map<String, dynamic>
          >(apiRouting, (value) => value.toMap()),
      'confidenceIntervals':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesConfidenceIntervals,
            Map<String, dynamic>
          >(confidenceIntervals, (value) => value.toMap()),
      'parameterSchemas':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesParameterSchemas,
            Map<String, dynamic>
          >(parameterSchemas, (value) => value.toMap()),
      'schemaInfo':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesSchemaInfo,
            Map<String, dynamic>
          >(schemaInfo, (value) => value.toMap()),
      'thresholds':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationFeaturesThresholds,
            Map<String, dynamic>
          >(thresholds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiRouting: pulumi.decodeObjectInput(
        map['apiRouting'],
        GetApiShieldOperationFeaturesApiRouting.fromMap,
      ),
      confidenceIntervals: pulumi.decodeObjectInput(
        map['confidenceIntervals'],
        GetApiShieldOperationFeaturesConfidenceIntervals.fromMap,
      ),
      parameterSchemas: pulumi.decodeObjectInput(
        map['parameterSchemas'],
        GetApiShieldOperationFeaturesParameterSchemas.fromMap,
      ),
      schemaInfo: pulumi.decodeObjectInput(
        map['schemaInfo'],
        GetApiShieldOperationFeaturesSchemaInfo.fromMap,
      ),
      thresholds: pulumi.decodeObjectInput(
        map['thresholds'],
        GetApiShieldOperationFeaturesThresholds.fromMap,
      ),
    );
  }
}
