import 'package:pulumi/pulumi.dart' as pulumi;

enum BasicPerfSampleSeriesSampleSeriesLabel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sampleSeriesTypeUnspecified("sampleSeriesTypeUnspecified"),
  memoryRssPrivate("memoryRssPrivate"),
  memoryRssShared("memoryRssShared"),
  memoryRssTotal("memoryRssTotal"),
  memoryTotal("memoryTotal"),
  cpuUser("cpuUser"),
  cpuKernel("cpuKernel"),
  cpuTotal("cpuTotal"),
  ntBytesTransferred("ntBytesTransferred"),
  ntBytesReceived("ntBytesReceived"),
  networkSent("networkSent"),
  networkReceived("networkReceived"),
  graphicsFrameRate("graphicsFrameRate");

  static BasicPerfSampleSeriesSampleSeriesLabel fromValue(String value) =>
      switch (value) {
        "sampleSeriesTypeUnspecified" => .sampleSeriesTypeUnspecified,
        "memoryRssPrivate" => .memoryRssPrivate,
        "memoryRssShared" => .memoryRssShared,
        "memoryRssTotal" => .memoryRssTotal,
        "memoryTotal" => .memoryTotal,
        "cpuUser" => .cpuUser,
        "cpuKernel" => .cpuKernel,
        "cpuTotal" => .cpuTotal,
        "ntBytesTransferred" => .ntBytesTransferred,
        "ntBytesReceived" => .ntBytesReceived,
        "networkSent" => .networkSent,
        "networkReceived" => .networkReceived,
        "graphicsFrameRate" => .graphicsFrameRate,
        _ => throw ArgumentError(
          'Unknown BasicPerfSampleSeriesSampleSeriesLabel value: $value',
        ),
      };
}
