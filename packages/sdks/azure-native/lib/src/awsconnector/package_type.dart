import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of deployment package. Set to ``Image`` for container image and set ``Zip`` for .zip file archive.
enum PackageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  image("Image"),
  zip("Zip");

  static PackageType fromValue(String value) => switch (value) {
    "Image" => .image,
    "Zip" => .zip,
    _ => throw ArgumentError('Unknown PackageType value: $value'),
  };
}
