import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoAttributesSearchable(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  yes("YES"),
  no("NO");

  static EnterpriseCrmEventbusProtoAttributesSearchable fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "YES" => .yes,
    "NO" => .no,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoAttributesSearchable value: $value',
    ),
  };
}
