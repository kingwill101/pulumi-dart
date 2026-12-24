import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryption keySource (provider). Possible values (case-insensitive):  Microsoft.Storage, Microsoft.Keyvault
enum KeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftStorage("Microsoft.Storage"),
  valueMicrosoftKeyvault("Microsoft.Keyvault");

  static KeySource fromValue(String value) => switch (value) {
    "Microsoft.Storage" => .valueMicrosoftStorage,
    "Microsoft.Keyvault" => .valueMicrosoftKeyvault,
    _ => throw ArgumentError('Unknown KeySource value: $value'),
  };
}
