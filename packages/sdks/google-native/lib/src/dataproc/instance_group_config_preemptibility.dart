import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies the preemptibility of the instance group.The default value for master and worker groups is NON_PREEMPTIBLE. This default cannot be changed.The default value for secondary instances is PREEMPTIBLE.
enum InstanceGroupConfigPreemptibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  preemptibilityUnspecified("PREEMPTIBILITY_UNSPECIFIED"),
  nonPreemptible("NON_PREEMPTIBLE"),
  preemptible("PREEMPTIBLE"),
  spot("SPOT");

  static InstanceGroupConfigPreemptibility fromValue(String value) =>
      switch (value) {
        "PREEMPTIBILITY_UNSPECIFIED" => .preemptibilityUnspecified,
        "NON_PREEMPTIBLE" => .nonPreemptible,
        "PREEMPTIBLE" => .preemptible,
        "SPOT" => .spot,
        _ => throw ArgumentError(
          'Unknown InstanceGroupConfigPreemptibility value: $value',
        ),
      };
}
