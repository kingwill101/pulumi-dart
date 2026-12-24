// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_configuration_async_inference_config_client_config.dart';
import 'endpoint_configuration_async_inference_config_output_config.dart';

class const EndpointConfigurationAsyncInferenceConfig({
  /// Configures the behavior of the client used by SageMaker AI to interact with the model container during asynchronous inference.
  final pulumi.Input<EndpointConfigurationAsyncInferenceConfigClientConfig?>?
  clientConfig,

  /// Configuration for asynchronous inference invocation outputs.
  required final pulumi.Input<
    EndpointConfigurationAsyncInferenceConfigOutputConfig
  >
  outputConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointConfigurationAsyncInferenceConfigClientConfig,
            Map<String, dynamic>
          >(clientConfig, (value) => value.toMap()),
      'outputConfig':
          pulumi.Input.mapInputValue<
            EndpointConfigurationAsyncInferenceConfigOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientConfig: pulumi.decodeOptionalObjectInput(
        map['clientConfig'],
        EndpointConfigurationAsyncInferenceConfigClientConfig.fromMap,
      ),
      outputConfig: pulumi.decodeObjectInput(
        map['outputConfig'],
        EndpointConfigurationAsyncInferenceConfigOutputConfig.fromMap,
      ),
    );
  }
}
