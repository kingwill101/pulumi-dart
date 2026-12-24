// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operations_result_features_api_routing.dart';
import 'get_api_shield_operations_result_features_confidence_intervals.dart';
import 'get_api_shield_operations_result_features_parameter_schemas.dart';
import 'get_api_shield_operations_result_features_schema_info.dart';
import 'get_api_shield_operations_result_features_thresholds.dart';

class const GetApiShieldOperationsResultFeatures({
  /// API Routing settings on endpoint.
  required final pulumi.Input<GetApiShieldOperationsResultFeaturesApiRouting>
  apiRouting,
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesConfidenceIntervals
  >
  confidenceIntervals,
  required final pulumi.Input<
    GetApiShieldOperationsResultFeaturesParameterSchemas
  >
  parameterSchemas,
  required final pulumi.Input<GetApiShieldOperationsResultFeaturesSchemaInfo>
  schemaInfo,
  required final pulumi.Input<GetApiShieldOperationsResultFeaturesThresholds>
  thresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiRouting':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesApiRouting,
            Map<String, dynamic>
          >(apiRouting, (value) => value.toMap()),
      'confidenceIntervals':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesConfidenceIntervals,
            Map<String, dynamic>
          >(confidenceIntervals, (value) => value.toMap()),
      'parameterSchemas':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesParameterSchemas,
            Map<String, dynamic>
          >(parameterSchemas, (value) => value.toMap()),
      'schemaInfo':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesSchemaInfo,
            Map<String, dynamic>
          >(schemaInfo, (value) => value.toMap()),
      'thresholds':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeaturesThresholds,
            Map<String, dynamic>
          >(thresholds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiRouting: pulumi.decodeObjectInput(
        map['apiRouting'],
        GetApiShieldOperationsResultFeaturesApiRouting.fromMap,
      ),
      confidenceIntervals: pulumi.decodeObjectInput(
        map['confidenceIntervals'],
        GetApiShieldOperationsResultFeaturesConfidenceIntervals.fromMap,
      ),
      parameterSchemas: pulumi.decodeObjectInput(
        map['parameterSchemas'],
        GetApiShieldOperationsResultFeaturesParameterSchemas.fromMap,
      ),
      schemaInfo: pulumi.decodeObjectInput(
        map['schemaInfo'],
        GetApiShieldOperationsResultFeaturesSchemaInfo.fromMap,
      ),
      thresholds: pulumi.decodeObjectInput(
        map['thresholds'],
        GetApiShieldOperationsResultFeaturesThresholds.fromMap,
      ),
    );
  }
}
