import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies the preemptibility of the instance group.The default value for master and worker groups is NON_PREEMPTIBLE. This default cannot be changed.The default value for secondary instances is PREEMPTIBLE.
enum InstanceGroupConfigPreemptibilityDataprocV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  preemptibilityUnspecified("PREEMPTIBILITY_UNSPECIFIED"),
  nonPreemptible("NON_PREEMPTIBLE"),
  preemptible("PREEMPTIBLE");

  static InstanceGroupConfigPreemptibilityDataprocV1beta2 fromValue(
    String value,
  ) => switch (value) {
    "PREEMPTIBILITY_UNSPECIFIED" => .preemptibilityUnspecified,
    "NON_PREEMPTIBLE" => .nonPreemptible,
    "PREEMPTIBLE" => .preemptible,
    _ => throw ArgumentError(
      'Unknown InstanceGroupConfigPreemptibilityDataprocV1beta2 value: $value',
    ),
  };
}
