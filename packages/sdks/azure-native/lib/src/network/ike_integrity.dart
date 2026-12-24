import 'package:pulumi/pulumi.dart' as pulumi;

/// The IKE integrity algorithm (IKE phase 2).
enum IkeIntegrity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMD5("MD5"),
  valueSHA1("SHA1"),
  valueSHA256("SHA256"),
  valueSHA384("SHA384"),
  valueGCMAES256("GCMAES256"),
  valueGCMAES128("GCMAES128");

  static IkeIntegrity fromValue(String value) => switch (value) {
    "MD5" => .valueMD5,
    "SHA1" => .valueSHA1,
    "SHA256" => .valueSHA256,
    "SHA384" => .valueSHA384,
    "GCMAES256" => .valueGCMAES256,
    "GCMAES128" => .valueGCMAES128,
    _ => throw ArgumentError('Unknown IkeIntegrity value: $value'),
  };
}
