import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of maintenance for session host components.
enum SessionHostComponentUpdateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueScheduled("Scheduled");

  static SessionHostComponentUpdateType fromValue(String value) =>
      switch (value) {
        "Default" => .valueDefault,
        "Scheduled" => .valueScheduled,
        _ => throw ArgumentError(
          'Unknown SessionHostComponentUpdateType value: $value',
        ),
      };
}
