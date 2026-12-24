import 'package:pulumi/pulumi.dart' as pulumi;

/// This property allows you to specify the permission of sharing gallery. Possible values are: **Private,** **Groups,** **Community.**
enum GallerySharingPermissionTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  private("Private"),
  groups("Groups"),
  community("Community");

  static GallerySharingPermissionTypes fromValue(String value) =>
      switch (value) {
        "Private" => .private,
        "Groups" => .groups,
        "Community" => .community,
        _ => throw ArgumentError(
          'Unknown GallerySharingPermissionTypes value: $value',
        ),
      };
}
