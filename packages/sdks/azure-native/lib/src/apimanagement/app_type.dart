import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the type of application which send the create user request. Default is legacy portal.
enum AppType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePortal("portal"),
  valueDeveloperPortal("developerPortal");

  static AppType fromValue(String value) => switch (value) {
    "portal" => .valuePortal,
    "developerPortal" => .valueDeveloperPortal,
    _ => throw ArgumentError('Unknown AppType value: $value'),
  };
}
