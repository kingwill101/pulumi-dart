import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  scopeUnspecified("SCOPE_UNSPECIFIED"),
  scopeUnchanged("SCOPE_UNCHANGED"),
  scopeChanged("SCOPE_CHANGED");

  static CVSSScope fromValue(String value) => switch (value) {
    "SCOPE_UNSPECIFIED" => .scopeUnspecified,
    "SCOPE_UNCHANGED" => .scopeUnchanged,
    "SCOPE_CHANGED" => .scopeChanged,
    _ => throw ArgumentError('Unknown CVSSScope value: $value'),
  };
}
