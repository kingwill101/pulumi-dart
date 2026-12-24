// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gpudriver_installation_config_gpu_driver_version.dart';

/// GPUDriverInstallationConfig specifies the version of GPU driver to be auto installed.
class const GPUDriverInstallationConfig({
  /// Mode for how the GPU driver is installed.
  final pulumi.Input<GPUDriverInstallationConfigGpuDriverVersion?>?
  gpuDriverVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gpuDriverVersion':
          ?pulumi.Input.mapOptionalInputValue<
            GPUDriverInstallationConfigGpuDriverVersion,
            String
          >(gpuDriverVersion, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gpuDriverVersion: pulumi.decodeEnumOptionalInput(
        map['gpuDriverVersion'],
        GPUDriverInstallationConfigGpuDriverVersion.fromValue,
      ),
    );
  }
}
