// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_image_config_kernel_gateway_image_config_file_system_config.dart';
import 'app_image_config_kernel_gateway_image_config_kernel_spec.dart';

class const AppImageConfigKernelGatewayImageConfig({
  /// The URL where the Git repository is located. See File System Config details below.
  final pulumi.Input<AppImageConfigKernelGatewayImageConfigFileSystemConfig?>?
  fileSystemConfig,

  /// The default branch for the Git repository. See Kernel Spec details below.
  required final pulumi.Input<
    List<AppImageConfigKernelGatewayImageConfigKernelSpec>
  >
  kernelSpecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppImageConfigKernelGatewayImageConfigFileSystemConfig,
            Map<String, dynamic>
          >(fileSystemConfig, (value) => value.toMap()),
      'kernelSpecs':
          pulumi.Input.mapInputValue<
            List<AppImageConfigKernelGatewayImageConfigKernelSpec>,
            List<Map<String, dynamic>>
          >(
            kernelSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  AppImageConfigKernelGatewayImageConfigKernelSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemConfig: pulumi.decodeOptionalObjectInput(
        map['fileSystemConfig'],
        AppImageConfigKernelGatewayImageConfigFileSystemConfig.fromMap,
      ),
      kernelSpecs: pulumi.decodeInput(
        map['kernelSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppImageConfigKernelGatewayImageConfigKernelSpec.fromMap,
        ),
      ),
    );
  }
}
