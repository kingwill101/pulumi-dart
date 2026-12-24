import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Configuration for VM IPs.
enum RuntimeEnvironmentIpConfiguration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  workerIpUnspecified("WORKER_IP_UNSPECIFIED"),
  workerIpPublic("WORKER_IP_PUBLIC"),
  workerIpPrivate("WORKER_IP_PRIVATE");

  static RuntimeEnvironmentIpConfiguration fromValue(String value) =>
      switch (value) {
        "WORKER_IP_UNSPECIFIED" => .workerIpUnspecified,
        "WORKER_IP_PUBLIC" => .workerIpPublic,
        "WORKER_IP_PRIVATE" => .workerIpPrivate,
        _ => throw ArgumentError(
          'Unknown RuntimeEnvironmentIpConfiguration value: $value',
        ),
      };
}
