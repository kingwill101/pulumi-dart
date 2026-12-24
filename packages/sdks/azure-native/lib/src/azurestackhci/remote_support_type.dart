import 'package:pulumi/pulumi.dart' as pulumi;

/// Remote support type.
enum RemoteSupportType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enable("Enable"),
  revoke("Revoke");

  static RemoteSupportType fromValue(String value) => switch (value) {
    "Enable" => .enable,
    "Revoke" => .revoke,
    _ => throw ArgumentError('Unknown RemoteSupportType value: $value'),
  };
}
