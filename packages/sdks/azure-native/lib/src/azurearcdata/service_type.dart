import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the resource represents a SQL Server engine or a SQL Server component service installed on the host.
enum ServiceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEngine("Engine"),
  valueSSRS("SSRS"),
  valueSSAS("SSAS"),
  valueSSIS("SSIS"),
  valuePBIRS("PBIRS");

  static ServiceType fromValue(String value) => switch (value) {
    "Engine" => .valueEngine,
    "SSRS" => .valueSSRS,
    "SSAS" => .valueSSAS,
    "SSIS" => .valueSSIS,
    "PBIRS" => .valuePBIRS,
    _ => throw ArgumentError('Unknown ServiceType value: $value'),
  };
}
