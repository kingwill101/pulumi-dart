// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_pipeline_image_scanning_configuration_ecr_configuration.dart';

class const ImagePipelineImageScanningConfiguration({
  /// Configuration block with ECR configuration for image scanning. Detailed below.
  final pulumi.Input<ImagePipelineImageScanningConfigurationEcrConfiguration?>?
  ecrConfiguration,

  /// Whether image scans are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? imageScanningEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ecrConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImagePipelineImageScanningConfigurationEcrConfiguration,
            Map<String, dynamic>
          >(ecrConfiguration, (value) => value.toMap()),
      'imageScanningEnabled': ?imageScanningEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ecrConfiguration: pulumi.decodeOptionalObjectInput(
        map['ecrConfiguration'],
        ImagePipelineImageScanningConfigurationEcrConfiguration.fromMap,
      ),
      imageScanningEnabled: pulumi.decodeOptionalInput(
        map['imageScanningEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
