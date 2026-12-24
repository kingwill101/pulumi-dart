// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_sql_application_configuration_input_input_processing_configuration_input_lambda_processor.dart';

class const ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputProcessingConfiguration({
  /// Lambda function used to preprocess the records in the stream before being processed by your application code. See `inputLambdaProcessor` Block below.
  required final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputProcessingConfigurationInputLambdaProcessor
  >
  inputLambdaProcessor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputLambdaProcessor':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputProcessingConfigurationInputLambdaProcessor,
            Map<String, dynamic>
          >(inputLambdaProcessor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputLambdaProcessor: pulumi.decodeObjectInput(
        map['inputLambdaProcessor'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputProcessingConfigurationInputLambdaProcessor
            .fromMap,
      ),
    );
  }
}
