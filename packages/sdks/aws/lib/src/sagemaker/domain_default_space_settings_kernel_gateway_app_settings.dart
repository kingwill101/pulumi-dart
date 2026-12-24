// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_space_settings_kernel_gateway_app_settings_custom_image.dart';
import 'domain_default_space_settings_kernel_gateway_app_settings_default_resource_spec.dart';

class const DomainDefaultSpaceSettingsKernelGatewayAppSettings({
  /// A list of custom SageMaker AI images that are configured to run as a KernelGateway app. see `customImage` Block below.
  final pulumi.Input<
    List<DomainDefaultSpaceSettingsKernelGatewayAppSettingsCustomImage>?
  >?
  customImages,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see `defaultResourceSpec` Block below.
  final pulumi.Input<
    DomainDefaultSpaceSettingsKernelGatewayAppSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,

  /// ARN of the Lifecycle Configurations.
  final pulumi.Input<List<String>?>? lifecycleConfigArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDefaultSpaceSettingsKernelGatewayAppSettingsCustomImage>,
            List<Map<String, dynamic>>
          >(
            customImages,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDefaultSpaceSettingsKernelGatewayAppSettingsCustomImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsKernelGatewayAppSettingsDefaultResourceSpec,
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
          DomainDefaultSpaceSettingsKernelGatewayAppSettingsCustomImage.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        DomainDefaultSpaceSettingsKernelGatewayAppSettingsDefaultResourceSpec
            .fromMap,
      ),
      lifecycleConfigArns: pulumi.decodeOptionalInput(
        map['lifecycleConfigArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
