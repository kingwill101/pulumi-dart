import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum LastRunErrorStatusCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eRROR("ERROR"),
  nONE("NONE");

  static LastRunErrorStatusCode fromValue(String value) => switch (value) {
    "ERROR" => .eRROR,
    "NONE" => .nONE,
    _ => throw ArgumentError('Unknown LastRunErrorStatusCode value: $value'),
  };
}
