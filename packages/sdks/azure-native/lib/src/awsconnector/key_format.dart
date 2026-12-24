import 'package:pulumi/pulumi.dart' as pulumi;

/// The format of the key pair. Default: ``pem``
enum KeyFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pem("pem"),
  ppk("ppk");

  static KeyFormat fromValue(String value) => switch (value) {
    "pem" => .pem,
    "ppk" => .ppk,
    _ => throw ArgumentError('Unknown KeyFormat value: $value'),
  };
}
