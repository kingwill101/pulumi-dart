import 'package:pulumi/pulumi.dart' as pulumi;

/// The version of the Docker builder.
enum BuilderVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  builderV1("BuilderV1"),
  builderBuildKit("BuilderBuildKit");

  static BuilderVersion fromValue(String value) => switch (value) {
    "BuilderV1" => .builderV1,
    "BuilderBuildKit" => .builderBuildKit,
    _ => throw ArgumentError('Unknown BuilderVersion value: $value'),
  };
}
