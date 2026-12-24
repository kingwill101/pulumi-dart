import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server connectivity option.
enum ConnectivityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lOCAL("LOCAL"),
  pRIVATE("PRIVATE"),
  pUBLIC("PUBLIC");

  static ConnectivityType fromValue(String value) => switch (value) {
    "LOCAL" => .lOCAL,
    "PRIVATE" => .pRIVATE,
    "PUBLIC" => .pUBLIC,
    _ => throw ArgumentError('Unknown ConnectivityType value: $value'),
  };
}
