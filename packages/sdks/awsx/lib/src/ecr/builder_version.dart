import 'package:pulumi/pulumi.dart' as pulumi;

/// The version of the Docker builder
enum BuilderVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBuilderV1("BuilderV1"),
  valueBuilderBuildKit("BuilderBuildKit");

  static BuilderVersion fromValue(String value) => switch (value) {
    "BuilderV1" => .valueBuilderV1,
    "BuilderBuildKit" => .valueBuilderBuildKit,
    _ => throw ArgumentError('Unknown BuilderVersion value: $value'),
  };
}
