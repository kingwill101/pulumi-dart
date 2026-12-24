import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryption keySource (provider). Possible values (case-insensitive):  Default, Microsoft.Keyvault
enum KeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  microsoftKeyvault("Microsoft.Keyvault");

  static KeySource fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Microsoft.Keyvault" => .microsoftKeyvault,
    _ => throw ArgumentError('Unknown KeySource value: $value'),
  };
}
