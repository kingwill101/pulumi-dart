import 'package:pulumi/pulumi.dart' as pulumi;

/// Host cloud the public cloud connector.
enum HostType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aWS("AWS");

  static HostType fromValue(String value) => switch (value) {
    "AWS" => .aWS,
    _ => throw ArgumentError('Unknown HostType value: $value'),
  };
}
