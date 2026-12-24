import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for VM IPs.
enum GoogleCloudDatapipelinesV1RuntimeEnvironmentIpConfiguration(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  workerIpUnspecified("WORKER_IP_UNSPECIFIED"),
  workerIpPublic("WORKER_IP_PUBLIC"),
  workerIpPrivate("WORKER_IP_PRIVATE");

  static GoogleCloudDatapipelinesV1RuntimeEnvironmentIpConfiguration fromValue(
    String value,
  ) => switch (value) {
    "WORKER_IP_UNSPECIFIED" => .workerIpUnspecified,
    "WORKER_IP_PUBLIC" => .workerIpPublic,
    "WORKER_IP_PRIVATE" => .workerIpPrivate,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatapipelinesV1RuntimeEnvironmentIpConfiguration value: $value',
    ),
  };
}
