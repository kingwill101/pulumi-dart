import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector Class
enum ConnectorClass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aZUREBLOBSOURCE("AZUREBLOBSOURCE"),
  aZUREBLOBSINK("AZUREBLOBSINK");

  static ConnectorClass fromValue(String value) => switch (value) {
    "AZUREBLOBSOURCE" => .aZUREBLOBSOURCE,
    "AZUREBLOBSINK" => .aZUREBLOBSINK,
    _ => throw ArgumentError('Unknown ConnectorClass value: $value'),
  };
}
