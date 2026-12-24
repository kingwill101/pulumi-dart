import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the image. Set to CloudBuild to let the system manages the image, where user will not be able to update image through image field. Set to ContainerImage for user provided image.
enum ImageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCloudBuild("CloudBuild"),
  valueContainerImage("ContainerImage");

  static ImageType fromValue(String value) => switch (value) {
    "CloudBuild" => .valueCloudBuild,
    "ContainerImage" => .valueContainerImage,
    _ => throw ArgumentError('Unknown ImageType value: $value'),
  };
}
