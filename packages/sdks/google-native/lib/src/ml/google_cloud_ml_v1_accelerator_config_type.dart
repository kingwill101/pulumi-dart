import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of accelerator to use.
enum GoogleCloudMlV1AcceleratorConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  acceleratorTypeUnspecified("ACCELERATOR_TYPE_UNSPECIFIED"),
  nvidiaTeslaK80("NVIDIA_TESLA_K80"),
  nvidiaTeslaP100("NVIDIA_TESLA_P100"),
  nvidiaTeslaV100("NVIDIA_TESLA_V100"),
  nvidiaTeslaP4("NVIDIA_TESLA_P4"),
  nvidiaTeslaT4("NVIDIA_TESLA_T4"),
  nvidiaTeslaA100("NVIDIA_TESLA_A100"),
  tpuV2("TPU_V2"),
  tpuV3("TPU_V3"),
  tpuV2Pod("TPU_V2_POD"),
  tpuV3Pod("TPU_V3_POD"),
  tpuV4Pod("TPU_V4_POD");

  static GoogleCloudMlV1AcceleratorConfigType fromValue(String value) =>
      switch (value) {
        "ACCELERATOR_TYPE_UNSPECIFIED" => .acceleratorTypeUnspecified,
        "NVIDIA_TESLA_K80" => .nvidiaTeslaK80,
        "NVIDIA_TESLA_P100" => .nvidiaTeslaP100,
        "NVIDIA_TESLA_V100" => .nvidiaTeslaV100,
        "NVIDIA_TESLA_P4" => .nvidiaTeslaP4,
        "NVIDIA_TESLA_T4" => .nvidiaTeslaT4,
        "NVIDIA_TESLA_A100" => .nvidiaTeslaA100,
        "TPU_V2" => .tpuV2,
        "TPU_V3" => .tpuV3,
        "TPU_V2_POD" => .tpuV2Pod,
        "TPU_V3_POD" => .tpuV3Pod,
        "TPU_V4_POD" => .tpuV4Pod,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1AcceleratorConfigType value: $value',
        ),
      };
}
