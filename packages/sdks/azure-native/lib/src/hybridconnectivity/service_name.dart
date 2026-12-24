import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the service. It is an optional property, if not provided, service configuration tokens issue code would be by passed.
enum ServiceName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sSH("SSH"),
  wAC("WAC");

  static ServiceName fromValue(String value) => switch (value) {
    "SSH" => .sSH,
    "WAC" => .wAC,
    _ => throw ArgumentError('Unknown ServiceName value: $value'),
  };
}
