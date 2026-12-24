import 'package:pulumi/pulumi.dart' as pulumi;

/// Used by the Application Insights system to determine what kind of flow this component was created by. This is to be set to 'Bluefield' when creating/updating a component via the REST API.
enum FlowType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bluefield("Bluefield");

  static FlowType fromValue(String value) => switch (value) {
    "Bluefield" => .bluefield,
    _ => throw ArgumentError('Unknown FlowType value: $value'),
  };
}
