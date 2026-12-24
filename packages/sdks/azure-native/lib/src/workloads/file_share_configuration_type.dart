import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of file share config, eg: Mount/CreateAndMount/Skip.
enum FileShareConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  skip("Skip"),
  createAndMount("CreateAndMount"),
  mount("Mount");

  static FileShareConfigurationType fromValue(String value) => switch (value) {
    "Skip" => .skip,
    "CreateAndMount" => .createAndMount,
    "Mount" => .mount,
    _ => throw ArgumentError(
      'Unknown FileShareConfigurationType value: $value',
    ),
  };
}
