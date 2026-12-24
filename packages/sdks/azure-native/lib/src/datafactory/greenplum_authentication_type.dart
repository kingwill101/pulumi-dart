import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to use. Type: string. Only used for V2.
enum GreenplumAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic");

  static GreenplumAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    _ => throw ArgumentError(
      'Unknown GreenplumAuthenticationType value: $value',
    ),
  };
}
