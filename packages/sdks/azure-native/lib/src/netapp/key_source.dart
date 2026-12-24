import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryption keySource (provider). Possible values (case-insensitive): Microsoft.NetApp, Microsoft.KeyVault
enum KeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  microsoftNetApp("Microsoft.NetApp"),
  microsoftKeyVault("Microsoft.KeyVault");

  static KeySource fromValue(String value) => switch (value) {
    "Microsoft.NetApp" => .microsoftNetApp,
    "Microsoft.KeyVault" => .microsoftKeyVault,
    _ => throw ArgumentError('Unknown KeySource value: $value'),
  };
}
