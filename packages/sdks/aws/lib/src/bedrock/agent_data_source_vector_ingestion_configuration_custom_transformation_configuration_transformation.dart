// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_custom_transformation_configuration_transformation_transformation_function.dart';

class const AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformation({
  /// When the service applies the transformation. Currently only `POST_CHUNKING` is supported.
  required final pulumi.Input<String> stepToApply,

  /// Lambda function that processes documents. See `transformationFunction` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunction?
  >?
  transformationFunction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stepToApply': stepToApply,
      'transformationFunction':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunction,
            Map<String, dynamic>
          >(transformationFunction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stepToApply: pulumi.decodeInput(map['stepToApply'], pulumi.decodeString),
      transformationFunction: pulumi.decodeOptionalObjectInput(
        map['transformationFunction'],
        AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunction
            .fromMap,
      ),
    );
  }
}
