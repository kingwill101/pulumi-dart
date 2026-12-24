import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the directory service used. Note that this enum may be extended in the future.
enum DirectoryServiceOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueAADDS("AADDS"),
  valueAD("AD"),
  valueAADKERB("AADKERB");

  static DirectoryServiceOptions fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "AADDS" => .valueAADDS,
    "AD" => .valueAD,
    "AADKERB" => .valueAADKERB,
    _ => throw ArgumentError('Unknown DirectoryServiceOptions value: $value'),
  };
}
