import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the group member.
enum GroupMemberType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVirtualNetwork("VirtualNetwork"),
  valueSubnet("Subnet");

  static GroupMemberType fromValue(String value) => switch (value) {
    "VirtualNetwork" => .valueVirtualNetwork,
    "Subnet" => .valueSubnet,
    _ => throw ArgumentError('Unknown GroupMemberType value: $value'),
  };
}
