import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the trigger associated with this scaling policy.
enum ServiceScalingTriggerKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAveragePartitionLoadTrigger("AveragePartitionLoadTrigger"),
  valueAverageServiceLoadTrigger("AverageServiceLoadTrigger");

  static ServiceScalingTriggerKind fromValue(String value) => switch (value) {
    "AveragePartitionLoadTrigger" => .valueAveragePartitionLoadTrigger,
    "AverageServiceLoadTrigger" => .valueAverageServiceLoadTrigger,
    _ => throw ArgumentError('Unknown ServiceScalingTriggerKind value: $value'),
  };
}
