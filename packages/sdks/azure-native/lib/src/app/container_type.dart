import 'package:pulumi/pulumi.dart' as pulumi;

/// The container type of the sessions.
enum ContainerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustomContainer("CustomContainer"),
  valuePythonLTS("PythonLTS");

  static ContainerType fromValue(String value) => switch (value) {
    "CustomContainer" => .valueCustomContainer,
    "PythonLTS" => .valuePythonLTS,
    _ => throw ArgumentError('Unknown ContainerType value: $value'),
  };
}
