import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for VM IPs.
enum WorkerPoolIpConfiguration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  workerIpUnspecified("WORKER_IP_UNSPECIFIED"),
  workerIpPublic("WORKER_IP_PUBLIC"),
  workerIpPrivate("WORKER_IP_PRIVATE");

  static WorkerPoolIpConfiguration fromValue(String value) => switch (value) {
    "WORKER_IP_UNSPECIFIED" => .workerIpUnspecified,
    "WORKER_IP_PUBLIC" => .workerIpPublic,
    "WORKER_IP_PRIVATE" => .workerIpPrivate,
    _ => throw ArgumentError('Unknown WorkerPoolIpConfiguration value: $value'),
  };
}
