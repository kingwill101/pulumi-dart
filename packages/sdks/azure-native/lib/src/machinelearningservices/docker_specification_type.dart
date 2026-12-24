import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Docker specification must be either Build or Image
enum DockerSpecificationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBuild("Build"),
  valueImage("Image");

  static DockerSpecificationType fromValue(String value) => switch (value) {
    "Build" => .valueBuild,
    "Image" => .valueImage,
    _ => throw ArgumentError('Unknown DockerSpecificationType value: $value'),
  };
}
