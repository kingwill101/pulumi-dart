import 'package:pulumi/pulumi.dart' as pulumi;

/// When to overwrite objects that already exist in the sink. If not set, overwrite behavior is determined by overwrite_objects_already_existing_in_sink.
enum TransferOptionsOverwriteWhen(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  overwriteWhenUnspecified("OVERWRITE_WHEN_UNSPECIFIED"),
  different("DIFFERENT"),
  never_("NEVER"),
  always("ALWAYS");

  static TransferOptionsOverwriteWhen fromValue(String value) =>
      switch (value) {
        "OVERWRITE_WHEN_UNSPECIFIED" => .overwriteWhenUnspecified,
        "DIFFERENT" => .different,
        "NEVER" => .never_,
        "ALWAYS" => .always,
        _ => throw ArgumentError(
          'Unknown TransferOptionsOverwriteWhen value: $value',
        ),
      };
}
