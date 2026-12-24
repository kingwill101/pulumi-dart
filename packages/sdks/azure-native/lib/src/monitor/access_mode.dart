import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the default access mode of queries through associated private endpoints in scope. If not specified default value is 'Open'. You can override this default setting for a specific private endpoint connection by adding an exclusion in the 'exclusions' array.
enum AccessMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  open("Open"),
  privateOnly("PrivateOnly");

  static AccessMode fromValue(String value) => switch (value) {
    "Open" => .open,
    "PrivateOnly" => .privateOnly,
    _ => throw ArgumentError('Unknown AccessMode value: $value'),
  };
}
