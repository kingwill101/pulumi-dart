import 'package:pulumi/pulumi.dart' as pulumi;

/// Accelerator model.
enum RuntimeAcceleratorConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  acceleratorTypeUnspecified("ACCELERATOR_TYPE_UNSPECIFIED"),
  nvidiaTeslaK80("NVIDIA_TESLA_K80"),
  nvidiaTeslaP100("NVIDIA_TESLA_P100"),
  nvidiaTeslaV100("NVIDIA_TESLA_V100"),
  nvidiaTeslaP4("NVIDIA_TESLA_P4"),
  nvidiaTeslaT4("NVIDIA_TESLA_T4"),
  nvidiaTeslaA100("NVIDIA_TESLA_A100"),
  nvidiaL4("NVIDIA_L4"),
  tpuV2("TPU_V2"),
  tpuV3("TPU_V3"),
  nvidiaTeslaT4Vws("NVIDIA_TESLA_T4_VWS"),
  nvidiaTeslaP100Vws("NVIDIA_TESLA_P100_VWS"),
  nvidiaTeslaP4Vws("NVIDIA_TESLA_P4_VWS");

  static RuntimeAcceleratorConfigType fromValue(String value) =>
      switch (value) {
        "ACCELERATOR_TYPE_UNSPECIFIED" => .acceleratorTypeUnspecified,
        "NVIDIA_TESLA_K80" => .nvidiaTeslaK80,
        "NVIDIA_TESLA_P100" => .nvidiaTeslaP100,
        "NVIDIA_TESLA_V100" => .nvidiaTeslaV100,
        "NVIDIA_TESLA_P4" => .nvidiaTeslaP4,
        "NVIDIA_TESLA_T4" => .nvidiaTeslaT4,
        "NVIDIA_TESLA_A100" => .nvidiaTeslaA100,
        "NVIDIA_L4" => .nvidiaL4,
        "TPU_V2" => .tpuV2,
        "TPU_V3" => .tpuV3,
        "NVIDIA_TESLA_T4_VWS" => .nvidiaTeslaT4Vws,
        "NVIDIA_TESLA_P100_VWS" => .nvidiaTeslaP100Vws,
        "NVIDIA_TESLA_P4_VWS" => .nvidiaTeslaP4Vws,
        _ => throw ArgumentError(
          'Unknown RuntimeAcceleratorConfigType value: $value',
        ),
      };
}
