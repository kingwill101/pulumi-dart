import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the security level for the driver connection to the data store. PreferredUnSecured : prefer unsecured, allow fallback to secured connection if required. OnlyUnSecured : strictly unsecured, no fallback.
enum NetezzaSecurityLevelType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  preferredUnSecured("PreferredUnSecured"),
  onlyUnSecured("OnlyUnSecured");

  static NetezzaSecurityLevelType fromValue(String value) => switch (value) {
    "PreferredUnSecured" => .preferredUnSecured,
    "OnlyUnSecured" => .onlyUnSecured,
    _ => throw ArgumentError('Unknown NetezzaSecurityLevelType value: $value'),
  };
}
