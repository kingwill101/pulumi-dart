// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_space_settings_kernel_gateway_app_settings_custom_image.dart';
import 'space_space_settings_kernel_gateway_app_settings_default_resource_spec.dart';

class const SpaceSpaceSettingsKernelGatewayAppSettings({
  /// A list of custom SageMaker AI images that are configured to run as a KernelGateway app. See `customImage` Block below.
  final pulumi.Input<
    List<SpaceSpaceSettingsKernelGatewayAppSettingsCustomImage>?
  >?
  customImages,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. See `defaultResourceSpec` Block below.
  required final pulumi.Input<
    SpaceSpaceSettingsKernelGatewayAppSettingsDefaultResourceSpec
  >
  defaultResourceSpec,

  /// ARN of the Lifecycle Configurations.
  final pulumi.Input<List<String>?>? lifecycleConfigArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpaceSpaceSettingsKernelGatewayAppSettingsCustomImage>,
            List<Map<String, dynamic>>
          >(
            customImages,
            (value) =>
                pulumi.Input.encodeList<
                  SpaceSpaceSettingsKernelGatewayAppSettingsCustomImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          pulumi.Input.mapInputValue<
            SpaceSpaceSettingsKernelGatewayAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
      'lifecycleConfigArns': ?lifecycleConfigArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customImages: pulumi.decodeOptionalInput(
        map['customImages'],
        (value) => pulumi.decodeObjectList(
          value,
          SpaceSpaceSettingsKernelGatewayAppSettingsCustomImage.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeObjectInput(
        map['defaultResourceSpec'],
        SpaceSpaceSettingsKernelGatewayAppSettingsDefaultResourceSpec.fromMap,
      ),
      lifecycleConfigArns: pulumi.decodeOptionalInput(
        map['lifecycleConfigArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
