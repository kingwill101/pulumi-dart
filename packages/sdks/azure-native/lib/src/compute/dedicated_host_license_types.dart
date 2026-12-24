import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the software license type that will be applied to the VMs deployed on the dedicated host. Possible values are: **None,** **Windows_Server_Hybrid,** **Windows_Server_Perpetual.** The default value is: **None.**
enum DedicatedHostLicenseTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueWindowsServerHybrid("Windows_Server_Hybrid"),
  valueWindowsServerPerpetual("Windows_Server_Perpetual");

  static DedicatedHostLicenseTypes fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Windows_Server_Hybrid" => .valueWindowsServerHybrid,
    "Windows_Server_Perpetual" => .valueWindowsServerPerpetual,
    _ => throw ArgumentError('Unknown DedicatedHostLicenseTypes value: $value'),
  };
}
