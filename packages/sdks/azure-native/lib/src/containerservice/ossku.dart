import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the OS SKU used by the agent pool. The default is Ubuntu if OSType is Linux. The default is Windows2019 when Kubernetes &lt;= 1.24 or Windows2022 when Kubernetes &gt;= 1.25 if OSType is Windows.
enum OSSKU(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUbuntu("Ubuntu"),
  valueAzureLinux("AzureLinux"),
  valueAzureLinux3("AzureLinux3"),
  valueCBLMariner("CBLMariner"),
  valueWindows2019("Windows2019"),
  valueWindows2022("Windows2022"),
  valueUbuntu2204("Ubuntu2204");

  static OSSKU fromValue(String value) => switch (value) {
    "Ubuntu" => .valueUbuntu,
    "AzureLinux" => .valueAzureLinux,
    "AzureLinux3" => .valueAzureLinux3,
    "CBLMariner" => .valueCBLMariner,
    "Windows2019" => .valueWindows2019,
    "Windows2022" => .valueWindows2022,
    "Ubuntu2204" => .valueUbuntu2204,
    _ => throw ArgumentError('Unknown OSSKU value: $value'),
  };
}
