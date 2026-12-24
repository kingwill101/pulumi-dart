import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the caching requirements. Possible values are: **None,**
/// **ReadOnly,** **ReadWrite.** The default values are: **None for Standard
/// storage. ReadOnly for Premium storage.**
enum CachingTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  readOnly("ReadOnly"),
  readWrite("ReadWrite");

  static CachingTypes fromValue(String value) => switch (value) {
    "None" => .none,
    "ReadOnly" => .readOnly,
    "ReadWrite" => .readWrite,
    _ => throw ArgumentError('Unknown CachingTypes value: $value'),
  };
}
