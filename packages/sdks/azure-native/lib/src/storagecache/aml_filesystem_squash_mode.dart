import 'package:pulumi/pulumi.dart' as pulumi;

/// Squash mode of the AML file system. 'All': User and Group IDs on files will be squashed to the provided values for all users on non-trusted systems. 'RootOnly': User and Group IDs on files will be squashed to provided values for solely the root user on non-trusted systems. 'None': No squashing of User and Group IDs is performed for any users on any systems.
enum AmlFilesystemSquashMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueRootOnly("RootOnly"),
  valueAll("All");

  static AmlFilesystemSquashMode fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "RootOnly" => .valueRootOnly,
    "All" => .valueAll,
    _ => throw ArgumentError('Unknown AmlFilesystemSquashMode value: $value'),
  };
}
