import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector status
enum ConnectorStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActive("active"),
  valueError("error"),
  valueSuspended("suspended");

  static ConnectorStatus fromValue(String value) => switch (value) {
    "active" => .valueActive,
    "error" => .valueError,
    "suspended" => .valueSuspended,
    _ => throw ArgumentError('Unknown ConnectorStatus value: $value'),
  };
}
