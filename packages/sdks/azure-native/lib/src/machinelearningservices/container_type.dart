import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of container to retrieve logs from.
enum ContainerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  storageInitializer("StorageInitializer"),
  inferenceServer("InferenceServer");

  static ContainerType fromValue(String value) => switch (value) {
    "StorageInitializer" => .storageInitializer,
    "InferenceServer" => .inferenceServer,
    _ => throw ArgumentError('Unknown ContainerType value: $value'),
  };
}
