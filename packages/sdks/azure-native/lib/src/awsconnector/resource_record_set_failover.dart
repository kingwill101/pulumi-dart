import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ResourceRecordSetFailover(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pRIMARY("PRIMARY"),
  sECONDARY("SECONDARY");

  static ResourceRecordSetFailover fromValue(String value) => switch (value) {
    "PRIMARY" => .pRIMARY,
    "SECONDARY" => .sECONDARY,
    _ => throw ArgumentError('Unknown ResourceRecordSetFailover value: $value'),
  };
}
