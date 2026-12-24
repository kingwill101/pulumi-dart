import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the action.
enum NamespaceDiscoveredManagementActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  call("Call"),
  read("Read"),
  write("Write");

  static NamespaceDiscoveredManagementActionType fromValue(String value) =>
      switch (value) {
        "Call" => .call,
        "Read" => .read,
        "Write" => .write,
        _ => throw ArgumentError(
          'Unknown NamespaceDiscoveredManagementActionType value: $value',
        ),
      };
}
