// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_configuration_async_inference_config_output_config_notification_config.dart';

class const EndpointConfigurationAsyncInferenceConfigOutputConfig({
  /// KMS key that SageMaker AI uses to encrypt the asynchronous inference output in S3.
  final pulumi.Input<String?>? kmsKeyId,

  /// Configuration for notifications of inference results for asynchronous inference.
  final pulumi.Input<
    EndpointConfigurationAsyncInferenceConfigOutputConfigNotificationConfig?
  >?
  notificationConfig,

  /// S3 location to upload failure inference responses to.
  final pulumi.Input<String?>? s3FailurePath,

  /// S3 location to upload inference responses to.
  required final pulumi.Input<String> s3OutputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'notificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointConfigurationAsyncInferenceConfigOutputConfigNotificationConfig,
            Map<String, dynamic>
          >(notificationConfig, (value) => value.toMap()),
      's3FailurePath': ?s3FailurePath,
      's3OutputPath': s3OutputPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      notificationConfig: pulumi.decodeOptionalObjectInput(
        map['notificationConfig'],
        EndpointConfigurationAsyncInferenceConfigOutputConfigNotificationConfig
            .fromMap,
      ),
      s3FailurePath: pulumi.decodeOptionalInput(
        map['s3FailurePath'],
        pulumi.decodeString,
      ),
      s3OutputPath: pulumi.decodeInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
    );
  }
}
