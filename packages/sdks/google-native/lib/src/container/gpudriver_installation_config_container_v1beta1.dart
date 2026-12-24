// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gpudriver_installation_config_gpu_driver_version_container_v1beta1.dart';

/// GPUDriverInstallationConfig specifies the version of GPU driver to be auto installed.
class const GPUDriverInstallationConfigContainerV1beta1({
  /// Mode for how the GPU driver is installed.
  final pulumi.Input<
    GPUDriverInstallationConfigGpuDriverVersionContainerV1beta1?
  >?
  gpuDriverVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpuDriverVersion':
          ?pulumi.Input.mapOptionalInputValue<
            GPUDriverInstallationConfigGpuDriverVersionContainerV1beta1,
            String
          >(gpuDriverVersion, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpuDriverVersion: pulumi.decodeEnumOptionalInput(
        map['gpuDriverVersion'],
        GPUDriverInstallationConfigGpuDriverVersionContainerV1beta1.fromValue,
      ),
    );
  }
}
