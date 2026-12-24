import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired action for requests captured by this rule.
enum IpFilterActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccept("Accept"),
  valueReject("Reject");

  static IpFilterActionType fromValue(String value) => switch (value) {
    "Accept" => .valueAccept,
    "Reject" => .valueReject,
    _ => throw ArgumentError('Unknown IpFilterActionType value: $value'),
  };
}
