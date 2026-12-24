import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the hostname is a standard or repository hostname.
enum HostType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueRepository("Repository");

  static HostType fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Repository" => .valueRepository,
    _ => throw ArgumentError('Unknown HostType value: $value'),
  };
}
