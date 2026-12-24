import 'package:pulumi/pulumi.dart' as pulumi;

/// Debug info option.
enum HDInsightActivityDebugInfoOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  always("Always"),
  failure("Failure");

  static HDInsightActivityDebugInfoOption fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "Always" => .always,
        "Failure" => .failure,
        _ => throw ArgumentError(
          'Unknown HDInsightActivityDebugInfoOption value: $value',
        ),
      };
}
