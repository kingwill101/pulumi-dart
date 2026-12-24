// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_image_scanning_configuration_ecr_configuration.dart';

class const GetImageImageScanningConfiguration({
  /// Configuration block with ECR configuration.
  required final pulumi.Input<
    List<GetImageImageScanningConfigurationEcrConfiguration>
  >
  ecrConfigurations,

  /// Indicates whether Image Builder keeps a snapshot of the vulnerability scans that Amazon Inspector runs against the build instance when you create a new image.
  required final pulumi.Input<bool> imageScanningEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ecrConfigurations':
          pulumi.Input.mapInputValue<
            List<GetImageImageScanningConfigurationEcrConfiguration>,
            List<Map<String, dynamic>>
          >(
            ecrConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageImageScanningConfigurationEcrConfiguration,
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
          GetImageImageScanningConfigurationEcrConfiguration.fromMap,
        ),
      ),
      imageScanningEnabled: pulumi.decodeInput(
        map['imageScanningEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
