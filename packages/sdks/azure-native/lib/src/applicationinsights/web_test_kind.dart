import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of web test this is, valid choices are ping, multistep and standard.
enum WebTestKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ping("ping"),
  multistep("multistep"),
  standard("standard");

  static WebTestKind fromValue(String value) => switch (value) {
    "ping" => .ping,
    "multistep" => .multistep,
    "standard" => .standard,
    _ => throw ArgumentError('Unknown WebTestKind value: $value'),
  };
}
