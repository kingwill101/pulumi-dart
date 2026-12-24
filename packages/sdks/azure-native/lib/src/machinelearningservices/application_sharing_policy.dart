import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy for sharing applications on this compute instance among users of parent workspace. If Personal, only the creator can access applications on this compute instance. When Shared, any workspace user can access applications on this instance depending on his/her assigned role.
enum ApplicationSharingPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  personal("Personal"),
  shared("Shared");

  static ApplicationSharingPolicy fromValue(String value) => switch (value) {
    "Personal" => .personal,
    "Shared" => .shared,
    _ => throw ArgumentError('Unknown ApplicationSharingPolicy value: $value'),
  };
}
