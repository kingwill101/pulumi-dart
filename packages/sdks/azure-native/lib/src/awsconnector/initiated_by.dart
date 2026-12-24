import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InitiatedBy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cUSTOMER("CUSTOMER"),
  sERVICE("SERVICE");

  static InitiatedBy fromValue(String value) => switch (value) {
    "CUSTOMER" => .cUSTOMER,
    "SERVICE" => .sERVICE,
    _ => throw ArgumentError('Unknown InitiatedBy value: $value'),
  };
}
