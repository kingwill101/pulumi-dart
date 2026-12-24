import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The type of accelerator(s) that may be attached to the machine as per accelerator_count.
enum GoogleCloudAiplatformV1beta1MachineSpecAcceleratorType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  acceleratorTypeUnspecified("ACCELERATOR_TYPE_UNSPECIFIED"),
  nvidiaTeslaK80("NVIDIA_TESLA_K80"),
  nvidiaTeslaP100("NVIDIA_TESLA_P100"),
  nvidiaTeslaV100("NVIDIA_TESLA_V100"),
  nvidiaTeslaP4("NVIDIA_TESLA_P4"),
  nvidiaTeslaT4("NVIDIA_TESLA_T4"),
  nvidiaTeslaA100("NVIDIA_TESLA_A100"),
  nvidiaA10080gb("NVIDIA_A100_80GB"),
  nvidiaL4("NVIDIA_L4"),
  nvidiaH10080gb("NVIDIA_H100_80GB"),
  tpuV2("TPU_V2"),
  tpuV3("TPU_V3"),
  tpuV4Pod("TPU_V4_POD"),
  tpuV5Litepod("TPU_V5_LITEPOD");

  static GoogleCloudAiplatformV1beta1MachineSpecAcceleratorType fromValue(
    String value,
  ) => switch (value) {
    "ACCELERATOR_TYPE_UNSPECIFIED" => .acceleratorTypeUnspecified,
    "NVIDIA_TESLA_K80" => .nvidiaTeslaK80,
    "NVIDIA_TESLA_P100" => .nvidiaTeslaP100,
    "NVIDIA_TESLA_V100" => .nvidiaTeslaV100,
    "NVIDIA_TESLA_P4" => .nvidiaTeslaP4,
    "NVIDIA_TESLA_T4" => .nvidiaTeslaT4,
    "NVIDIA_TESLA_A100" => .nvidiaTeslaA100,
    "NVIDIA_A100_80GB" => .nvidiaA10080gb,
    "NVIDIA_L4" => .nvidiaL4,
    "NVIDIA_H100_80GB" => .nvidiaH10080gb,
    "TPU_V2" => .tpuV2,
    "TPU_V3" => .tpuV3,
    "TPU_V4_POD" => .tpuV4Pod,
    "TPU_V5_LITEPOD" => .tpuV5Litepod,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1MachineSpecAcceleratorType value: $value',
    ),
  };
}
