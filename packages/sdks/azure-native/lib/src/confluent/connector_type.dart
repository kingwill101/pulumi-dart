import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector Type
enum ConnectorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sINK("SINK"),
  sOURCE("SOURCE");

  static ConnectorType fromValue(String value) => switch (value) {
    "SINK" => .sINK,
    "SOURCE" => .sOURCE,
    _ => throw ArgumentError('Unknown ConnectorType value: $value'),
  };
}
