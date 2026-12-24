import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the caching requirements. Possible values are: **None,** **ReadOnly,** **ReadWrite.** The defaulting behavior is: **None for Standard storage. ReadOnly for Premium storage.**
enum CachingTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueReadOnly("ReadOnly"),
  valueReadWrite("ReadWrite");

  static CachingTypes fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "ReadOnly" => .valueReadOnly,
    "ReadWrite" => .valueReadWrite,
    _ => throw ArgumentError('Unknown CachingTypes value: $value'),
  };
}
