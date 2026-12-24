import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether or not to record twin / relationship property and item removals, including removals of indexed or keyed values (such as map entries, array elements, etc.). This feature is de-activated unless explicitly set to 'true'. Setting this property to 'true' will generate an additional column in the property events table in ADX.
enum RecordPropertyAndItemRemovals(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("true"),
  valueFalse("false");

  static RecordPropertyAndItemRemovals fromValue(String value) =>
      switch (value) {
        "true" => .valueTrue,
        "false" => .valueFalse,
        _ => throw ArgumentError(
          'Unknown RecordPropertyAndItemRemovals value: $value',
        ),
      };
}
