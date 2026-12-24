import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ResolverLevelMetricsBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fULLREQUESTRESOLVERMETRICS("FULL_REQUEST_RESOLVER_METRICS"),
  pERRESOLVERMETRICS("PER_RESOLVER_METRICS");

  static ResolverLevelMetricsBehavior fromValue(String value) =>
      switch (value) {
        "FULL_REQUEST_RESOLVER_METRICS" => .fULLREQUESTRESOLVERMETRICS,
        "PER_RESOLVER_METRICS" => .pERRESOLVERMETRICS,
        _ => throw ArgumentError(
          'Unknown ResolverLevelMetricsBehavior value: $value',
        ),
      };
}
