import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the action.
enum ManagementActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  call("Call"),
  read("Read"),
  write("Write");

  static ManagementActionType fromValue(String value) => switch (value) {
    "Call" => .call,
    "Read" => .read,
    "Write" => .write,
    _ => throw ArgumentError('Unknown ManagementActionType value: $value'),
  };
}
