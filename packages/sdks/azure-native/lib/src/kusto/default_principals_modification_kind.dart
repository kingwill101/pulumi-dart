import 'package:pulumi/pulumi.dart' as pulumi;

/// The default principals modification kind
enum DefaultPrincipalsModificationKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnion("Union"),
  valueReplace("Replace"),
  valueNone("None");

  static DefaultPrincipalsModificationKind fromValue(String value) =>
      switch (value) {
        "Union" => .valueUnion,
        "Replace" => .valueReplace,
        "None" => .valueNone,
        _ => throw ArgumentError(
          'Unknown DefaultPrincipalsModificationKind value: $value',
        ),
      };
}
