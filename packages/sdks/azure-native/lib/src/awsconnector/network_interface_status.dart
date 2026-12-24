import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum NetworkInterfaceStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  associated("associated"),
  attaching("attaching"),
  available("available"),
  detaching("detaching"),
  inUse("in-use");

  static NetworkInterfaceStatus fromValue(String value) => switch (value) {
    "associated" => .associated,
    "attaching" => .attaching,
    "available" => .available,
    "detaching" => .detaching,
    "in-use" => .inUse,
    _ => throw ArgumentError('Unknown NetworkInterfaceStatus value: $value'),
  };
}
