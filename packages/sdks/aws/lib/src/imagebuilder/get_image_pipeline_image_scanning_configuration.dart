// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_pipeline_image_scanning_configuration_ecr_configuration.dart';

class const GetImagePipelineImageScanningConfiguration({
  /// List if an object with ECR configuration for image scanning
  required final pulumi.Input<
    List<GetImagePipelineImageScanningConfigurationEcrConfiguration>
  >
  ecrConfigurations,

  /// Whether image scanning is enabled.
  required final pulumi.Input<bool> imageScanningEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ecrConfigurations':
          pulumi.Input.mapInputValue<
            List<GetImagePipelineImageScanningConfigurationEcrConfiguration>,
            List<Map<String, dynamic>>
          >(
            ecrConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetImagePipelineImageScanningConfigurationEcrConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageScanningEnabled': imageScanningEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ecrConfigurations: pulumi.decodeInput(
        map['ecrConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImagePipelineImageScanningConfigurationEcrConfiguration.fromMap,
        ),
      ),
      imageScanningEnabled: pulumi.decodeInput(
        map['imageScanningEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
