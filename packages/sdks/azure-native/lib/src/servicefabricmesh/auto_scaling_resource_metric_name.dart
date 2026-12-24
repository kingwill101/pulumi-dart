import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the resource.
enum AutoScalingResourceMetricName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCpu("cpu"),
  valueMemoryInGB("memoryInGB");

  static AutoScalingResourceMetricName fromValue(String value) =>
      switch (value) {
        "cpu" => .valueCpu,
        "memoryInGB" => .valueMemoryInGB,
        _ => throw ArgumentError(
          'Unknown AutoScalingResourceMetricName value: $value',
        ),
      };
}
