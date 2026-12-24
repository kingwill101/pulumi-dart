import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum SourceAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cODECONNECTIONS("CODECONNECTIONS"),
  oAUTH("OAUTH");

  static SourceAuthType fromValue(String value) => switch (value) {
    "CODECONNECTIONS" => .cODECONNECTIONS,
    "OAUTH" => .oAUTH,
    _ => throw ArgumentError('Unknown SourceAuthType value: $value'),
  };
}
