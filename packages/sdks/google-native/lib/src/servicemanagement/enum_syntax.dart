import 'package:pulumi/pulumi.dart' as pulumi;

/// The source syntax.
enum EnumSyntax(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  syntaxProto2("SYNTAX_PROTO2"),
  syntaxProto3("SYNTAX_PROTO3"),
  syntaxEditions("SYNTAX_EDITIONS");

  static EnumSyntax fromValue(String value) => switch (value) {
    "SYNTAX_PROTO2" => .syntaxProto2,
    "SYNTAX_PROTO3" => .syntaxProto3,
    "SYNTAX_EDITIONS" => .syntaxEditions,
    _ => throw ArgumentError('Unknown EnumSyntax value: $value'),
  };
}
