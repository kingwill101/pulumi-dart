// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_features_api_routing.dart';
import 'api_shield_operation_features_confidence_intervals.dart';
import 'api_shield_operation_features_parameter_schemas.dart';
import 'api_shield_operation_features_schema_info.dart';
import 'api_shield_operation_features_thresholds.dart';

class const ApiShieldOperationFeatures({
  /// API Routing settings on endpoint.
  final pulumi.Input<ApiShieldOperationFeaturesApiRouting?>? apiRouting,
  final pulumi.Input<ApiShieldOperationFeaturesConfidenceIntervals?>?
  confidenceIntervals,
  final pulumi.Input<ApiShieldOperationFeaturesParameterSchemas?>?
  parameterSchemas,
  final pulumi.Input<ApiShieldOperationFeaturesSchemaInfo?>? schemaInfo,
  final pulumi.Input<ApiShieldOperationFeaturesThresholds?>? thresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiRouting':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesApiRouting,
            Map<String, dynamic>
          >(apiRouting, (value) => value.toMap()),
      'confidenceIntervals':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesConfidenceIntervals,
            Map<String, dynamic>
          >(confidenceIntervals, (value) => value.toMap()),
      'parameterSchemas':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesParameterSchemas,
            Map<String, dynamic>
          >(parameterSchemas, (value) => value.toMap()),
      'schemaInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesSchemaInfo,
            Map<String, dynamic>
          >(schemaInfo, (value) => value.toMap()),
      'thresholds':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeaturesThresholds,
            Map<String, dynamic>
          >(thresholds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiRouting: pulumi.decodeOptionalObjectInput(
        map['apiRouting'],
        ApiShieldOperationFeaturesApiRouting.fromMap,
      ),
      confidenceIntervals: pulumi.decodeOptionalObjectInput(
        map['confidenceIntervals'],
        ApiShieldOperationFeaturesConfidenceIntervals.fromMap,
      ),
      parameterSchemas: pulumi.decodeOptionalObjectInput(
        map['parameterSchemas'],
        ApiShieldOperationFeaturesParameterSchemas.fromMap,
      ),
      schemaInfo: pulumi.decodeOptionalObjectInput(
        map['schemaInfo'],
        ApiShieldOperationFeaturesSchemaInfo.fromMap,
      ),
      thresholds: pulumi.decodeOptionalObjectInput(
        map['thresholds'],
        ApiShieldOperationFeaturesThresholds.fromMap,
      ),
    );
  }
}
