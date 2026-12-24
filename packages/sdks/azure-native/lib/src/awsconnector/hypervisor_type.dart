import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum HypervisorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ovm("ovm"),
  xen("xen");

  static HypervisorType fromValue(String value) => switch (value) {
    "ovm" => .ovm,
    "xen" => .xen,
    _ => throw ArgumentError('Unknown HypervisorType value: $value'),
  };
}
