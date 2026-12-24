import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mode that ProxyAgent will execute on if the feature is enabled.
/// ProxyAgent will start to audit or monitor but not enforce access control over
/// requests to host endpoints in Audit mode, while in Enforce mode it will enforce
/// access control. The default value is Enforce mode.
enum Mode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  audit("Audit"),
  enforce("Enforce");

  static Mode fromValue(String value) => switch (value) {
    "Audit" => .audit,
    "Enforce" => .enforce,
    _ => throw ArgumentError('Unknown Mode value: $value'),
  };
}
