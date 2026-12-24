import 'package:pulumi/pulumi.dart' as pulumi;

/// Association Type
enum AssociationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  subnets("subnets");

  static AssociationType fromValue(String value) => switch (value) {
    "subnets" => .subnets,
    _ => throw ArgumentError('Unknown AssociationType value: $value'),
  };
}
