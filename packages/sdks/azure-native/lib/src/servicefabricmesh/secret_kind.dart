import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the kind of secret.
enum SecretKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInlinedValue("inlinedValue");

  static SecretKind fromValue(String value) => switch (value) {
    "inlinedValue" => .valueInlinedValue,
    _ => throw ArgumentError('Unknown SecretKind value: $value'),
  };
}
