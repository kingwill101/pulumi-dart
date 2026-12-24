import 'package:pulumi/pulumi.dart' as pulumi;

/// The IPSec integrity algorithm (IKE phase 1).
enum IpsecIntegrity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMD5("MD5"),
  valueSHA1("SHA1"),
  valueSHA256("SHA256"),
  valueGCMAES128("GCMAES128"),
  valueGCMAES192("GCMAES192"),
  valueGCMAES256("GCMAES256");

  static IpsecIntegrity fromValue(String value) => switch (value) {
    "MD5" => .valueMD5,
    "SHA1" => .valueSHA1,
    "SHA256" => .valueSHA256,
    "GCMAES128" => .valueGCMAES128,
    "GCMAES192" => .valueGCMAES192,
    "GCMAES256" => .valueGCMAES256,
    _ => throw ArgumentError('Unknown IpsecIntegrity value: $value'),
  };
}
