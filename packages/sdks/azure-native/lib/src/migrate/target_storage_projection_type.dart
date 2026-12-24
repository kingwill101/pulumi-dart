import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the target projection type.
enum TargetStorageProjectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueContainerFileSystem("ContainerFileSystem"),
  valuePersistentVolume("PersistentVolume");

  static TargetStorageProjectionType fromValue(String value) => switch (value) {
    "ContainerFileSystem" => .valueContainerFileSystem,
    "PersistentVolume" => .valuePersistentVolume,
    _ => throw ArgumentError(
      'Unknown TargetStorageProjectionType value: $value',
    ),
  };
}
