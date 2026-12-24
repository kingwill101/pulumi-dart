import 'package:pulumi/pulumi.dart' as pulumi;

enum InstancePlatform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  linuxUnix("Linux/UNIX"),
  redHatEnterpriseLinux("Red Hat Enterprise Linux"),
  suseLinux("SUSE Linux"),
  windows("Windows"),
  windowsWithSqlServer("Windows with SQL Server"),
  windowsWithSqlServerEnterprise("Windows with SQL Server Enterprise"),
  windowsWithSqlServerStandard("Windows with SQL Server Standard"),
  windowsWithSqlServerWeb("Windows with SQL Server Web");

  static InstancePlatform fromValue(String value) => switch (value) {
    "Linux/UNIX" => .linuxUnix,
    "Red Hat Enterprise Linux" => .redHatEnterpriseLinux,
    "SUSE Linux" => .suseLinux,
    "Windows" => .windows,
    "Windows with SQL Server" => .windowsWithSqlServer,
    "Windows with SQL Server Enterprise" => .windowsWithSqlServerEnterprise,
    "Windows with SQL Server Standard" => .windowsWithSqlServerStandard,
    "Windows with SQL Server Web" => .windowsWithSqlServerWeb,
    _ => throw ArgumentError('Unknown InstancePlatform value: $value'),
  };
}
