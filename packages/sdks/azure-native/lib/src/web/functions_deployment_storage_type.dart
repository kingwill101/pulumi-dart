import 'package:pulumi/pulumi.dart' as pulumi;

/// Property to select Azure Storage type. Available options: blobContainer.
enum FunctionsDeploymentStorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  blobContainer("blobContainer");

  static FunctionsDeploymentStorageType fromValue(String value) =>
      switch (value) {
        "blobContainer" => .blobContainer,
        _ => throw ArgumentError(
          'Unknown FunctionsDeploymentStorageType value: $value',
        ),
      };
}
