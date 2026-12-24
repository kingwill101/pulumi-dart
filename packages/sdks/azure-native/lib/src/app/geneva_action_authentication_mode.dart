import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication mode for Geneva Actions
enum GenevaActionAuthenticationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oAuth("OAuth"),
  wSTrust("WS-Trust");

  static GenevaActionAuthenticationMode fromValue(String value) =>
      switch (value) {
        "OAuth" => .oAuth,
        "WS-Trust" => .wSTrust,
        _ => throw ArgumentError(
          'Unknown GenevaActionAuthenticationMode value: $value',
        ),
      };
}
