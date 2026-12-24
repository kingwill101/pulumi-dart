import 'package:pulumi/pulumi.dart' as pulumi;

/// The data connector kind
enum DataConnectorDefinitionKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustomizable("Customizable");

  static DataConnectorDefinitionKind fromValue(String value) => switch (value) {
    "Customizable" => .valueCustomizable,
    _ => throw ArgumentError(
      'Unknown DataConnectorDefinitionKind value: $value',
    ),
  };
}
