import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of GPU sharing strategy to enable on the GPU node.
enum GPUSharingConfigGpuSharingStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gpuSharingStrategyUnspecified("GPU_SHARING_STRATEGY_UNSPECIFIED"),
  timeSharing("TIME_SHARING");

  static GPUSharingConfigGpuSharingStrategy fromValue(String value) =>
      switch (value) {
        "GPU_SHARING_STRATEGY_UNSPECIFIED" => .gpuSharingStrategyUnspecified,
        "TIME_SHARING" => .timeSharing,
        _ => throw ArgumentError(
          'Unknown GPUSharingConfigGpuSharingStrategy value: $value',
        ),
      };
}
