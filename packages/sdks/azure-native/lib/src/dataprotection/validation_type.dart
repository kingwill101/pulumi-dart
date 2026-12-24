import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of validation. In case of DeepValidation, all validations from /validateForBackup API will run again.
enum ValidationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueShallowValidation("ShallowValidation"),
  valueDeepValidation("DeepValidation");

  static ValidationType fromValue(String value) => switch (value) {
    "ShallowValidation" => .valueShallowValidation,
    "DeepValidation" => .valueDeepValidation,
    _ => throw ArgumentError('Unknown ValidationType value: $value'),
  };
}
