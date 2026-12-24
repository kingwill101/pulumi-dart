import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of custom IP prefix. Should be Singular, Parent, or Child.
enum CustomIpPrefixType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingular("Singular"),
  valueParent("Parent"),
  valueChild("Child");

  static CustomIpPrefixType fromValue(String value) => switch (value) {
    "Singular" => .valueSingular,
    "Parent" => .valueParent,
    "Child" => .valueChild,
    _ => throw ArgumentError('Unknown CustomIpPrefixType value: $value'),
  };
}
