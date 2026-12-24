import 'package:pulumi/pulumi.dart' as pulumi;

/// Effect for taint.
enum NodeTaintEffectContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  effectUnspecified("EFFECT_UNSPECIFIED"),
  noSchedule("NO_SCHEDULE"),
  preferNoSchedule("PREFER_NO_SCHEDULE"),
  noExecute("NO_EXECUTE");

  static NodeTaintEffectContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "EFFECT_UNSPECIFIED" => .effectUnspecified,
        "NO_SCHEDULE" => .noSchedule,
        "PREFER_NO_SCHEDULE" => .preferNoSchedule,
        "NO_EXECUTE" => .noExecute,
        _ => throw ArgumentError(
          'Unknown NodeTaintEffectContainerV1beta1 value: $value',
        ),
      };
}
