import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Networking ACL Action.
enum ACLAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static ACLAction fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown ACLAction value: $value'),
  };
}
