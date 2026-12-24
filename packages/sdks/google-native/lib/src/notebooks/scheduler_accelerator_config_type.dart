import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of this accelerator.
enum SchedulerAcceleratorConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schedulerAcceleratorTypeUnspecified("SCHEDULER_ACCELERATOR_TYPE_UNSPECIFIED"),
  nvidiaTeslaK80("NVIDIA_TESLA_K80"),
  nvidiaTeslaP100("NVIDIA_TESLA_P100"),
  nvidiaTeslaV100("NVIDIA_TESLA_V100"),
  nvidiaTeslaP4("NVIDIA_TESLA_P4"),
  nvidiaTeslaT4("NVIDIA_TESLA_T4"),
  nvidiaTeslaA100("NVIDIA_TESLA_A100"),
  tpuV2("TPU_V2"),
  tpuV3("TPU_V3");

  static SchedulerAcceleratorConfigType fromValue(String value) =>
      switch (value) {
        "SCHEDULER_ACCELERATOR_TYPE_UNSPECIFIED" =>
          .schedulerAcceleratorTypeUnspecified,
        "NVIDIA_TESLA_K80" => .nvidiaTeslaK80,
        "NVIDIA_TESLA_P100" => .nvidiaTeslaP100,
        "NVIDIA_TESLA_V100" => .nvidiaTeslaV100,
        "NVIDIA_TESLA_P4" => .nvidiaTeslaP4,
        "NVIDIA_TESLA_T4" => .nvidiaTeslaT4,
        "NVIDIA_TESLA_A100" => .nvidiaTeslaA100,
        "TPU_V2" => .tpuV2,
        "TPU_V3" => .tpuV3,
        _ => throw ArgumentError(
          'Unknown SchedulerAcceleratorConfigType value: $value',
        ),
      };
}
