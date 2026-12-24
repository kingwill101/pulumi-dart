// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_configuration_data_capture_config_capture_content_type_header.dart';
import 'endpoint_configuration_data_capture_config_capture_option.dart';

class const EndpointConfigurationDataCaptureConfig({
  /// Content type headers to capture. See `captureContentTypeHeader` below.
  final pulumi.Input<
    EndpointConfigurationDataCaptureConfigCaptureContentTypeHeader?
  >?
  captureContentTypeHeader,

  /// What data to capture. Fields are documented below.
  required final pulumi.Input<
    List<EndpointConfigurationDataCaptureConfigCaptureOption>
  >
  captureOptions,

  /// URL for S3 location where the captured data is stored.
  required final pulumi.Input<String> destinationS3Uri,

  /// Flag to enable data capture. Defaults to `false`.
  final pulumi.Input<bool?>? enableCapture,

  /// Portion of data to capture. Should be between 0 and 100.
  required final pulumi.Input<int> initialSamplingPercentage,

  /// ARN of a KMS key that SageMaker AI uses to encrypt the captured data on S3.
  final pulumi.Input<String?>? kmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'captureContentTypeHeader':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointConfigurationDataCaptureConfigCaptureContentTypeHeader,
            Map<String, dynamic>
          >(captureContentTypeHeader, (value) => value.toMap()),
      'captureOptions':
          pulumi.Input.mapInputValue<
            List<EndpointConfigurationDataCaptureConfigCaptureOption>,
            List<Map<String, dynamic>>
          >(
            captureOptions,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointConfigurationDataCaptureConfigCaptureOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationS3Uri': destinationS3Uri,
      'enableCapture': ?enableCapture,
      'initialSamplingPercentage': initialSamplingPercentage,
      'kmsKeyId': ?kmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captureContentTypeHeader: pulumi.decodeOptionalObjectInput(
        map['captureContentTypeHeader'],
        EndpointConfigurationDataCaptureConfigCaptureContentTypeHeader.fromMap,
      ),
      captureOptions: pulumi.decodeInput(
        map['captureOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointConfigurationDataCaptureConfigCaptureOption.fromMap,
        ),
      ),
      destinationS3Uri: pulumi.decodeInput(
        map['destinationS3Uri'],
        pulumi.decodeString,
      ),
      enableCapture: pulumi.decodeOptionalInput(
        map['enableCapture'],
        pulumi.decodeBool,
      ),
      initialSamplingPercentage: pulumi.decodeInput(
        map['initialSamplingPercentage'],
        pulumi.decodeInt,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
