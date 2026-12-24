import 'package:pulumi/pulumi.dart' as pulumi;

/// Property to set the failover mode of the availability group replica
enum ArcSqlServerFailoverMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAUTOMATIC("AUTOMATIC"),
  valueMANUAL("MANUAL"),
  valueEXTERNAL("EXTERNAL"),
  valueNONE("NONE");

  static ArcSqlServerFailoverMode fromValue(String value) => switch (value) {
    "AUTOMATIC" => .valueAUTOMATIC,
    "MANUAL" => .valueMANUAL,
    "EXTERNAL" => .valueEXTERNAL,
    "NONE" => .valueNONE,
    _ => throw ArgumentError('Unknown ArcSqlServerFailoverMode value: $value'),
  };
}
