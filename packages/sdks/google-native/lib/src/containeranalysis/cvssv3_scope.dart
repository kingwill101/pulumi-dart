import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSv3Scope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  scopeUnspecified("SCOPE_UNSPECIFIED"),
  scopeUnchanged("SCOPE_UNCHANGED"),
  scopeChanged("SCOPE_CHANGED");

  static CVSSv3Scope fromValue(String value) => switch (value) {
    "SCOPE_UNSPECIFIED" => .scopeUnspecified,
    "SCOPE_UNCHANGED" => .scopeUnchanged,
    "SCOPE_CHANGED" => .scopeChanged,
    _ => throw ArgumentError('Unknown CVSSv3Scope value: $value'),
  };
}
