import 'package:pulumi/pulumi.dart' as pulumi;

/// The purpose of the dnc controller resource.
enum ControllerPurpose(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTest("test"),
  valueProd("prod");

  static ControllerPurpose fromValue(String value) => switch (value) {
    "test" => .valueTest,
    "prod" => .valueProd,
    _ => throw ArgumentError('Unknown ControllerPurpose value: $value'),
  };
}
