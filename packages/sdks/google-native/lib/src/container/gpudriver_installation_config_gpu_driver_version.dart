import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode for how the GPU driver is installed.
enum GPUDriverInstallationConfigGpuDriverVersion(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  gpuDriverVersionUnspecified("GPU_DRIVER_VERSION_UNSPECIFIED"),
  installationDisabled("INSTALLATION_DISABLED"),
  default_("DEFAULT"),
  latest("LATEST");

  static GPUDriverInstallationConfigGpuDriverVersion fromValue(String value) =>
      switch (value) {
        "GPU_DRIVER_VERSION_UNSPECIFIED" => .gpuDriverVersionUnspecified,
        "INSTALLATION_DISABLED" => .installationDisabled,
        "DEFAULT" => .default_,
        "LATEST" => .latest,
        _ => throw ArgumentError(
          'Unknown GPUDriverInstallationConfigGpuDriverVersion value: $value',
        ),
      };
}
