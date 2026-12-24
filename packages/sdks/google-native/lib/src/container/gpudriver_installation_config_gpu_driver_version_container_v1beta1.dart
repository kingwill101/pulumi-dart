import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode for how the GPU driver is installed.
enum GPUDriverInstallationConfigGpuDriverVersionContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  gpuDriverVersionUnspecified("GPU_DRIVER_VERSION_UNSPECIFIED"),
  installationDisabled("INSTALLATION_DISABLED"),
  default_("DEFAULT"),
  latest("LATEST");

  static GPUDriverInstallationConfigGpuDriverVersionContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "GPU_DRIVER_VERSION_UNSPECIFIED" => .gpuDriverVersionUnspecified,
    "INSTALLATION_DISABLED" => .installationDisabled,
    "DEFAULT" => .default_,
    "LATEST" => .latest,
    _ => throw ArgumentError(
      'Unknown GPUDriverInstallationConfigGpuDriverVersionContainerV1beta1 value: $value',
    ),
  };
}
