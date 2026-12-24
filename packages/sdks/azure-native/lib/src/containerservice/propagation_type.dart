import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the policy to be used. Default is Placement.
enum PropagationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  placement("Placement");

  static PropagationType fromValue(String value) => switch (value) {
    "Placement" => .placement,
    _ => throw ArgumentError('Unknown PropagationType value: $value'),
  };
}
