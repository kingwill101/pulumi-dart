// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_image_scanning_configuration_ecr_configuration.dart';

class const ImageImageScanningConfiguration({
  /// Configuration block with ECR configuration. Detailed below.
  final pulumi.Input<ImageImageScanningConfigurationEcrConfiguration?>?
  ecrConfiguration,

  /// Indicates whether Image Builder keeps a snapshot of the vulnerability scans that Amazon Inspector runs against the build instance when you create a new image. Defaults to `false`.
  final pulumi.Input<bool?>? imageScanningEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ecrConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImageImageScanningConfigurationEcrConfiguration,
            Map<String, dynamic>
          >(ecrConfiguration, (value) => value.toMap()),
      'imageScanningEnabled': ?imageScanningEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ecrConfiguration: pulumi.decodeOptionalObjectInput(
        map['ecrConfiguration'],
        ImageImageScanningConfigurationEcrConfiguration.fromMap,
      ),
      imageScanningEnabled: pulumi.decodeOptionalInput(
        map['imageScanningEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
