import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of validation to run against a matching request.
enum ValidationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSwagger("Swagger");

  static ValidationType fromValue(String value) => switch (value) {
    "Swagger" => .valueSwagger,
    _ => throw ArgumentError('Unknown ValidationType value: $value'),
  };
}
