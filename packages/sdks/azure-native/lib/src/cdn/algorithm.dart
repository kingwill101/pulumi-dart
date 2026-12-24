import 'package:pulumi/pulumi.dart' as pulumi;

/// Algorithm to use for URL signing
enum Algorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sHA256("SHA256");

  static Algorithm fromValue(String value) => switch (value) {
    "SHA256" => .sHA256,
    _ => throw ArgumentError('Unknown Algorithm value: $value'),
  };
}
