import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of this accelerator.
enum AcceleratorConfigTypeNotebooksV2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  acceleratorTypeUnspecified("ACCELERATOR_TYPE_UNSPECIFIED"),
  nvidiaTeslaP100("NVIDIA_TESLA_P100"),
  nvidiaTeslaV100("NVIDIA_TESLA_V100"),
  nvidiaTeslaP4("NVIDIA_TESLA_P4"),
  nvidiaTeslaT4("NVIDIA_TESLA_T4"),
  nvidiaTeslaA100("NVIDIA_TESLA_A100"),
  nvidiaA10080gb("NVIDIA_A100_80GB"),
  nvidiaL4("NVIDIA_L4"),
  nvidiaTeslaT4Vws("NVIDIA_TESLA_T4_VWS"),
  nvidiaTeslaP100Vws("NVIDIA_TESLA_P100_VWS"),
  nvidiaTeslaP4Vws("NVIDIA_TESLA_P4_VWS");

  static AcceleratorConfigTypeNotebooksV2 fromValue(String value) =>
      switch (value) {
        "ACCELERATOR_TYPE_UNSPECIFIED" => .acceleratorTypeUnspecified,
        "NVIDIA_TESLA_P100" => .nvidiaTeslaP100,
        "NVIDIA_TESLA_V100" => .nvidiaTeslaV100,
        "NVIDIA_TESLA_P4" => .nvidiaTeslaP4,
        "NVIDIA_TESLA_T4" => .nvidiaTeslaT4,
        "NVIDIA_TESLA_A100" => .nvidiaTeslaA100,
        "NVIDIA_A100_80GB" => .nvidiaA10080gb,
        "NVIDIA_L4" => .nvidiaL4,
        "NVIDIA_TESLA_T4_VWS" => .nvidiaTeslaT4Vws,
        "NVIDIA_TESLA_P100_VWS" => .nvidiaTeslaP100Vws,
        "NVIDIA_TESLA_P4_VWS" => .nvidiaTeslaP4Vws,
        _ => throw ArgumentError(
          'Unknown AcceleratorConfigTypeNotebooksV2 value: $value',
        ),
      };
}
