import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource Type of Application.
enum RemoteApplicationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInBuilt("InBuilt"),
  valueMsixApplication("MsixApplication");

  static RemoteApplicationType fromValue(String value) => switch (value) {
    "InBuilt" => .valueInBuilt,
    "MsixApplication" => .valueMsixApplication,
    _ => throw ArgumentError('Unknown RemoteApplicationType value: $value'),
  };
}
