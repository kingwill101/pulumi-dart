import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to perform based on the match or no match of the IpMask.
enum IpActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow");

  static IpActionType fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    _ => throw ArgumentError('Unknown IpActionType value: $value'),
  };
}
