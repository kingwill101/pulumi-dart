// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_custom_transformation_configuration_transformation_transformation_function_transformation_lambda_configuration.dart';

class const AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunction({
  /// Configuration of the Lambda function. See `transformationLambdaConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunctionTransformationLambdaConfiguration?
  >?
  transformationLambdaConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transformationLambdaConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunctionTransformationLambdaConfiguration,
            Map<String, dynamic>
          >(transformationLambdaConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transformationLambdaConfiguration: pulumi.decodeOptionalObjectInput(
        map['transformationLambdaConfiguration'],
        AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunctionTransformationLambdaConfiguration
            .fromMap,
      ),
    );
  }
}
