import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of location of the data in the workspace. Can be either tables or files.
enum DataflowEndpointFabricPathType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  files("Files"),
  tables("Tables");

  static DataflowEndpointFabricPathType fromValue(String value) =>
      switch (value) {
        "Files" => .files,
        "Tables" => .tables,
        _ => throw ArgumentError(
          'Unknown DataflowEndpointFabricPathType value: $value',
        ),
      };
}
