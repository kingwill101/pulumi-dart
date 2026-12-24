// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationAsyncInferenceConfigClientConfig({
  /// Maximum number of concurrent requests sent by the SageMaker AI client to the model container. If no value is provided, SageMaker AI will choose an optimal value for you.
  final pulumi.Input<int?>? maxConcurrentInvocationsPerInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxConcurrentInvocationsPerInstance':
          ?maxConcurrentInvocationsPerInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConcurrentInvocationsPerInstance: pulumi.decodeOptionalInput(
        map['maxConcurrentInvocationsPerInstance'],
        pulumi.decodeInt,
      ),
    );
  }
}
