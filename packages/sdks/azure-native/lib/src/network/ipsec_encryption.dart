import 'package:pulumi/pulumi.dart' as pulumi;

/// The IPSec encryption algorithm (IKE phase 1).
enum IpsecEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueDES("DES"),
  valueDES3("DES3"),
  valueAES128("AES128"),
  valueAES192("AES192"),
  valueAES256("AES256"),
  valueGCMAES128("GCMAES128"),
  valueGCMAES192("GCMAES192"),
  valueGCMAES256("GCMAES256");

  static IpsecEncryption fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "DES" => .valueDES,
    "DES3" => .valueDES3,
    "AES128" => .valueAES128,
    "AES192" => .valueAES192,
    "AES256" => .valueAES256,
    "GCMAES128" => .valueGCMAES128,
    "GCMAES192" => .valueGCMAES192,
    "GCMAES256" => .valueGCMAES256,
    _ => throw ArgumentError('Unknown IpsecEncryption value: $value'),
  };
}
