import 'package:pulumi/pulumi.dart' as pulumi;

enum DataSamplingConfigBehaviorsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataSamplingBehaviorUnspecified("DATA_SAMPLING_BEHAVIOR_UNSPECIFIED"),
  disabled("DISABLED"),
  alwaysOn("ALWAYS_ON"),
  exceptions("EXCEPTIONS");

  static DataSamplingConfigBehaviorsItem fromValue(String value) =>
      switch (value) {
        "DATA_SAMPLING_BEHAVIOR_UNSPECIFIED" =>
          .dataSamplingBehaviorUnspecified,
        "DISABLED" => .disabled,
        "ALWAYS_ON" => .alwaysOn,
        "EXCEPTIONS" => .exceptions,
        _ => throw ArgumentError(
          'Unknown DataSamplingConfigBehaviorsItem value: $value',
        ),
      };
}
