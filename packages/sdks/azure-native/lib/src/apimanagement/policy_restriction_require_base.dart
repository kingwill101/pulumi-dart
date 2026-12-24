import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if base policy should be enforced for the policy document.
enum PolicyRestrictionRequireBase(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("true"),
  valueFalse("false");

  static PolicyRestrictionRequireBase fromValue(String value) =>
      switch (value) {
        "true" => .valueTrue,
        "false" => .valueFalse,
        _ => throw ArgumentError(
          'Unknown PolicyRestrictionRequireBase value: $value',
        ),
      };
}
