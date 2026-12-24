import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum SocketAddrOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("Any"),
  iPMatch("IPMatch");

  static SocketAddrOperator fromValue(String value) => switch (value) {
    "Any" => .any,
    "IPMatch" => .iPMatch,
    _ => throw ArgumentError('Unknown SocketAddrOperator value: $value'),
  };
}
