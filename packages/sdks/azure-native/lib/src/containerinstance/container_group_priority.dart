import 'package:pulumi/pulumi.dart' as pulumi;

/// The priority of the container group.
enum ContainerGroupPriority(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRegular("Regular"),
  valueSpot("Spot");

  static ContainerGroupPriority fromValue(String value) => switch (value) {
    "Regular" => .valueRegular,
    "Spot" => .valueSpot,
    _ => throw ArgumentError('Unknown ContainerGroupPriority value: $value'),
  };
}
