import 'package:pulumi/pulumi.dart' as pulumi;

/// The IKE encryption algorithm (IKE phase 2).
enum IkeEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDES("DES"),
  valueDES3("DES3"),
  valueAES128("AES128"),
  valueAES192("AES192"),
  valueAES256("AES256"),
  valueGCMAES256("GCMAES256"),
  valueGCMAES128("GCMAES128");

  static IkeEncryption fromValue(String value) => switch (value) {
    "DES" => .valueDES,
    "DES3" => .valueDES3,
    "AES128" => .valueAES128,
    "AES192" => .valueAES192,
    "AES256" => .valueAES256,
    "GCMAES256" => .valueGCMAES256,
    "GCMAES128" => .valueGCMAES128,
    _ => throw ArgumentError('Unknown IkeEncryption value: $value'),
  };
}
