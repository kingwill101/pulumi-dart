import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the image. Possible values are: docker - For docker images. azureml - For AzureML Environment images (custom and curated)
enum ImageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  docker("docker"),
  azureml("azureml");

  static ImageType fromValue(String value) => switch (value) {
    "docker" => .docker,
    "azureml" => .azureml,
    _ => throw ArgumentError('Unknown ImageType value: $value'),
  };
}
