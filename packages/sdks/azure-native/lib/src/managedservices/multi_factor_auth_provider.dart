import 'package:pulumi/pulumi.dart' as pulumi;

/// The multi-factor authorization provider to be used for just-in-time access requests.
enum MultiFactorAuthProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzure("Azure"),
  valueNone("None");

  static MultiFactorAuthProvider fromValue(String value) => switch (value) {
    "Azure" => .valueAzure,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown MultiFactorAuthProvider value: $value'),
  };
}
