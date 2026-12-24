import 'package:pulumi/pulumi.dart' as pulumi;

/// The ephemeral type of the image.
enum EphemeralType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  automatic("Automatic"),
  cacheDisk("CacheDisk"),
  resourceDisk("ResourceDisk");

  static EphemeralType fromValue(String value) => switch (value) {
    "Automatic" => .automatic,
    "CacheDisk" => .cacheDisk,
    "ResourceDisk" => .resourceDisk,
    _ => throw ArgumentError('Unknown EphemeralType value: $value'),
  };
}
