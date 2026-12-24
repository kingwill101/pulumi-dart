import 'package:pulumi/pulumi.dart' as pulumi;

/// The container technology to be used.
enum ContainerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dockerCompatible("DockerCompatible"),
  criCompatible("CriCompatible");

  static ContainerType fromValue(String value) => switch (value) {
    "DockerCompatible" => .dockerCompatible,
    "CriCompatible" => .criCompatible,
    _ => throw ArgumentError('Unknown ContainerType value: $value'),
  };
}
